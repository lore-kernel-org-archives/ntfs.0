Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944358;
	b=ixwq9kXE3xm4kqjbT5XYlzw/U6AfnsGK7JyPElaXYb0dTcYFmm3QGx7SLe1FlJdLt0Ul
	 tRQWn5dCvxO/v9kBSuw12OHDnzn5TcubZtYvjP5NQgPZJ7thVb3lg+Y6lnK50IHDhklKW
	 I16F/3mTTNmvSZpwqgj5znnWp+Ir9r3U77jMxHzacR5cPaShOIawEDiw8fvWGfqod0IDM
	 IGawkFlupiVKviYskdhINuT2W3cUZjqhf2lk95zmL4TOElohCEqiSeekRzH7ALAbNI2bZ
	 Sr0uJpn+daJLBpuEj3LNTXQM2kGWLx7CfoHlxVn3hSTm/Thmax0Sbb9brGpJekrDv/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944358;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nfN7O+AlQ2FXgb4Kh5DVy4Fz5GxSs16PFrk72ILPY44=;
	b=Z719ypnc8aI9BExZ3rYPzKNC1BMMv1Ad7VD/36TsOJ2w/kIWGlYTQJm58WA+CEhTTfxy
	 AuDX8jZ67vyQPxcau+GnCTMmvEgEQrgkhWFkdfKchO7dVfpkQnhUa8RxSlTQexAeqQ4gf
	 tIEVNA0GeMHg61UmiSalfkvBcq+fhT4XxPmyX0Kg5oVKnmL8fPFbFgApe9uaQel7nnW0+
	 er+8GHjD4zqYIcmcfHqfUJafJ+gVIfIQzv/52adMWF7GLGz9FxvlHZ7hqs7d6W07jJxb8
	 kMlXZtIqD+cuZrrq2LCWvW2yc07Uj2hjpa9m23ARlslS/H1n++rhmaRCTwQTJiS9e7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7kp6Odk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102BE606A334
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7kp6Odk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944357;
	b=khRZiZAXXMazRfip7fYUTnqu9U0hv3KuHZZWO3aJpWIuAYSYGAp3Jg91JhuGeuxRgTZo
	 RY6lKK7bk3ulGvE5HocJeA0BJBOdpRQRUVsv9GHV2+7gs4b4vXoEuOW9XcuHDuKaqGezL
	 iqVqse0VcRVv9qiCZ0yWOwYwRG9zlGUz7tAEptj6mz3r/Z6NSyCpEesuC5ImaWC+zx4Hm
	 Uc92O18iF+X+iouyp1CymXkrp9sUrdQDVGu02KxNQxzMEgAs9fmyTb2qjP3vVKv+IRoTR
	 jtI3FhIzOov1+HTBFLsMLxNettdPkRKGOY1hZK+lKR4WRmssCTzqlubUf0dCt39XXuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nfN7O+AlQ2FXgb4Kh5DVy4Fz5GxSs16PFrk72ILPY44=;
	b=dIivqsO/1jHGnBU+MCPQ4JuIquURe66ci0cEOU9or0h3oWtksyA+ozpCybg+u+Qedyqy
	 8303g+uVl+4kNjpquaKZThfxLDPFnf4qCHcgndgyBg64wmhG318io02L+NK6+hE1YtI6V
	 qoYlFRVp7uSifv6AR+4wTtchttu2SRHFU1XZFFvhzxLbvJfKpaVJIZ9izqvt6IPi9QL6o
	 5ADA6rNzBLsD+nX/kkcXXzK+2LQBpSrQcwXkVzJB2Jj8s632fFu6uM+4u/JCFx3GRrU0m
	 dvEfT2SVYlscAFbokpeS2pVEtyPW1/GGsKJyuzdOUiKC30QBkDPE2UQnwD6Mf6CWg1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B7FE1F000E8;
	Tue, 22 Dec 2026 12:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944357;
	bh=nfN7O+AlQ2FXgb4Kh5DVy4Fz5GxSs16PFrk72ILPY44=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P7kp6Odkf1JG+qIjOvqDNhW9x8p0bmbyD5zUl8AJ4oDncTvO/F0VK3XFaj9d/CX6B
	 IgIMo9lXqLWgpLXH5ryjjUsmdRi5TRhsjUjeb3U5Nit/aVzlXCsXYPLi0ZFGwVQvZI
	 B3zcnCW0RhB/eH2pjVF0sS2aXBFrDksnX5xN+ygBXEUpvrGfddZfYHDMjDuHMJafB4
	 vAbo83pVJlJvxjkPkFFg5UEdQgFGHU3TPSIA28SM62eP3qBRaBWtAJTEIP7iOlpZtC
	 fBYVwX8FnIkWHFDnVP962rihXWzYEDj51t5O2HqC6dp8uDe4aecvpb8OdbNjKdk2G6
	 Q36gkglAnBmLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0502567D8;
	Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:20 +0100
Subject: [PATCH v6 9/9] ntfs: stop readdir in an index that is not a tree
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-ntfs-metadata-folio-nofs-v6-9-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2468;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=uSYtSqdhSsnbB71YeRub+m27dpaKYiS0BamgePCE0N4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEkUdY/9f52xnLrqly5usGfw5s3TRfTZp6XtMyh0bL
 U9+vNjdUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIn8XMzw33uO68ITWk6X3hxh
 q3SbdrtDfd3HuC9OKtnrfeW3WZal32VkOF+6eMshx9WG87Y0r4jI1dpo2N7y6bFxTu6RYx7bPXj
 /cAAA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

In a damaged index, the entries of a block can all point to the same
child block. ntfs_readdir() then walks through that block once for each
of them. With 30 blocks that each point to the next one twice, that
is a billion times, with the mrec_lock of the directory held. The check
for unsorted names does not end this when none of the names is shown,
for example because all are DOS names.

Count the entries, and return -EIO when there are more than the index
has room for.

tests/ntfs_readdir_error.sh in linux-ntfs [1] takes seconds instead
of milliseconds without this change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index a4ca190e534..1183d8a5e4a 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -745,6 +745,26 @@ static int ntfs_ia_blocks_readahead(struct ntfs_inode *ia_ni, loff_t pos)
 	return 0;
 }
 
+/*
+ * Are there bytes for @nr entries in the index?  In a damaged one, several
+ * entries can point to the same block, and those in it as well.  The walk down
+ * all these ways takes hours, although the index is small.
+ */
+static bool ntfs_readdir_fits(struct ntfs_index_context *ictx, u64 nr)
+{
+	struct ntfs_inode *ndir = ictx->idx_ni;
+	loff_t size = ndir->vol->mft_record_size;
+
+	if (ictx->ia_ni)
+		size += i_size_read(VFS_I(ictx->ia_ni));
+	if (nr <= size / sizeof(struct index_entry_header))
+		return true;
+
+	ntfs_error(ndir->vol->sb, "Index of directory inode %llu is not a tree.",
+		   ndir->mft_no);
+	return false;
+}
+
 /*
  * ntfs_readdir_fill - copy index entries of a directory to a buffer
  * @file:	open directory
@@ -778,6 +798,7 @@ static int ntfs_readdir_fill(struct file *file, struct dir_context *actor,
 	struct rb_root ra_root = RB_ROOT;
 	struct file_ra_state *ra;
 	unsigned int nofs_flags;
+	u64 nr = 0;
 
 	*used = 0;
 	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
@@ -923,6 +944,10 @@ static int ntfs_readdir_fill(struct file *file, struct dir_context *actor,
 		if (!next)
 			break;
 nextdir:
+		if (!ntfs_readdir_fits(ictx, ++nr)) {
+			err = -EIO;
+			goto out;
+		}
 		if (ie_pos < actor->pos) {
 			ie_pos += le16_to_cpu(next->length);
 			continue;

-- 
2.56.1


