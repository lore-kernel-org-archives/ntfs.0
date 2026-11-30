Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038685;
	b=cMVt6QX9m24KUuMpYav/g8L6cq/7VnkhPyM4xtxMLvWzlT6bjdo3YCe3TvvWOZaPyYTw
	 G//ZRBDYyLr55nQnBt+jkpD5ppST6U0y6PNqPr7xYoSlA9nffPxogZqa9mdu0Q8suiRV1
	 Ri3nKLmpE3LOmgzimIyU5U5LuPKxhglt836Dit3sAjzgkI/SD0S5CnzF5mq7VSHquy8c5
	 IrHBvtNhYZkqhEhelj+OSaXWJfrt4pM2iiQx9fU3DsFQ7k/TQnYqEu3TyiU6KJbOLCwlm
	 zvn+d6J46/J5zNa+6qq4RcYU0vT+xRZhPpnZECKCbQ/1TmRD1ZeWh2iX7y7trd8sx0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qH1L2lf90N9u2kRJxR7i9p/Tm2vTplN62+SoQ3vpBog=;
	b=dNksnk+ukgLCf53Z7a4rm9SS40PdOFSTGXL6zW2eqt9IvQonFfXadEOX3zMEUuXEnQ5s
	 0ar+9rXY9moPB3piDWuR+QjwRhUKmzeNoBCgfUidxpXriTaac3Hlv8Uy+8jMRJnjM7Tb9
	 v4+irxm3XmeJDSsAP7Aw9d6eeT9Rd4fuhmLGrkkh3flvnxF1uVwXAYGSNEq+aKicIAsrH
	 3/X59dFvCFkjOseQ9cRg8NDRMlHtfBnVPrzftIVNjHazptQYMnh2v3zWe9gpF9zOXjSmH
	 VNKh9gqarGyCYEnP0FRJxeLQavJeCqslFFO/OJUpalnkGtZJVKJ0uLXS6+oJgOKSLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae1ft60x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF00606A31C
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 11:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae1ft60x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0231F00896;
	Mon, 30 Nov 2026 11:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038684;
	bh=qH1L2lf90N9u2kRJxR7i9p/Tm2vTplN62+SoQ3vpBog=;
	h=From:To:Cc:Subject:Date;
	b=Ae1ft60xPbHbWHNOo5VX/ossMG/8H5e28ss6JlEtVwvAxL4mY8KVG7YdpPkNk5Jhr
	 FSYvG/JAlL6Qye/LZKuPOhTjvPLAYaYXo58UdqCuxWjwfzZupNLNUe9Vcm7GgLSx91
	 QU5yAYnGisyQSN4trzgfGq5wSjs1qw629sYJ4MG89d5kXsfqTHwMIKirZePw+ij2/K
	 SGk2WFaIa3XBjcrthMflzmOya++GxhusNF2kP2CpPKpj5E0sDKInH1GrTDKK0S2knc
	 irzXQRny9YTk51cOZuUXxhy8GIloGvbgdbPlmxwynUXFNl73Vp0CSK2iCVzIFm4qgY
	 Hk99R4rfKTp7w==
From: Namjae Jeon <linkinjeon@kernel.org>
To: hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH] ntfs: avoid lock inversion when stream base is the containing directory
Date: Mon, 30 Nov 2026 20:37:55 +0900
Message-Id: <20261130113755.27049-1-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The VFS acquires the stream inode's i_rwsem with the parent directory
locked during unlink. Stream setattr takes the base inode's i_rwsem
with the stream inode locked. If a directory index entry points back
to that directory, concurrent unlink and setattr can deadlock.

Check for a directory self-reference in the common stream base lookup,
after validating the MFT sequence number. Treat the root's own index
entry as absent, as readdir does, and report -EIO for self references
in other directories.

Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
 fs/ntfs/named_stream.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index b4bd6c7cc45f..8d5c8a32741d 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -311,6 +311,12 @@ struct inode *ntfs_stream_lookup_inode_by_name(struct inode *dir_ino,
 		iput(inode);
 		return ERR_PTR(-EIO);
 	}
+	if (inode == dir_ino) {
+		iput(inode);
+		if (NTFS_I(dir_ino)->mft_no == FILE_root)
+			return ERR_PTR(-ENOENT);
+		return ERR_PTR(-EIO);
+	}
 	return inode;
 }
 
-- 
2.25.1

