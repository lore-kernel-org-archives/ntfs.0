Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370797;
	b=rjdqNd3p5avDSXSAGh4cwfXieuwqaxJ4++0M2eaaVVXMsOiF+cPXoEcD9OwlgXJbB/Sd
	 wLRurZ5qGQplAvxtgakZHsEyPs2rrJP75QOf1+JJmyBNhS4SsEfvurfYcZ1DqV33eo8yu
	 0hll2lxnYKobb4z+zI41L9DSTNWS1Ky3Cd/wfVjgwmpbarajtHP0p6ucxG0nO/uYabyA9
	 fHEFn3KbaDUW38fkCyaouZv7sy3aaoh193J2nXLiusM4rB8vhznVqq3GtktIbv34OzEBa
	 RSmwKhWncTwEC6OmcApH0sGEWDR7SJZesZ7qaaGZTKZ6xhO7Eii10p4xO5hh+4Vd5aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370797;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=KUWRoLcDrss/uefN5Z+9wHiYxPcbllMcH85Iq1+Qvbc=;
	b=T2PnBYkac+vfQddJ26PqWsCVyiN0YZrVaEQcG2UqQNPsqlYxHYZKKSIHDBhr/3zOcjvI
	 1Z1VP2h2sPIXajm1clPY1Imm/DhUmwNwyTiO1v7U9hhwPikpUTTAmbJzQw5g2YGbNSalF
	 Kl7ktEw1MzbyI+rp4GHJtdA0BpLD7+70CG6ViVqqgjk5Vl8edGusxpl5oxQ1+tzc3pSPy
	 X1QzfeQPPdXOVrlxiAC9rBZYsEGEZsvPL2Dz28KBaBHd6IP4goGyx43tgSiEELerhTJYb
	 JZDeFzxDFbT/Wn06m63Cy5hwD1oOKlP1I6yyZYQ6+kQqw3b04MHtUG4VYn2djPmW52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pzqyJOXi;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7535F606A32C
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7535F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pzqyJOXi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=KU
	WRoLcDrss/uefN5Z+9wHiYxPcbllMcH85Iq1+Qvbc=; b=pzqyJOXi2dc/BQBqe9
	J8HWBCUruBVyLNOi9Op7SDAIR17C5Xezagk+f9/+aE5M77QuLj4k0pJ8GO7veiC5
	IN44oLhp2udMmv8SXqcAjMzC5qan855B5Ok/w9TpOgol2SRQ83YEdDMg1QZqotcf
	XEN9qHMH+ZGGia7X3RwSowD2o=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXN51dcRJr+AU0Jw--.45472S9;
	Fri, 04 Dec 2026 15:53:07 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 31/31] ntfs: report attribute move removal and cleanup failures
Date: Fri,  4 Dec 2026 15:49:24 +0800
Message-Id: <20261204074924.3927421-32-wangxuewen_ky@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204074924.3927421-1-wangxuewen_ky@163.com>
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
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
X-CM-TRANSID:QCgvCgAXN51dcRJr+AU0Jw--.45472S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxJry5Gw4xWry7Zw1xtF4ktFb_yoW8Xr4kpa
	92k3s7Ka4DtF17Kws5KFW2qa4IvFykur4UXw17G3W3Zan8t3ZFqFWxtFySga4FkFZ5Jw4U
	X3Wjq3y5AFW5uFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_eHq9UUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbCzQPTvGsScWPtVgAA3x

From: Xuewen Wang <wangxuewen@kylinos.cn>

The earlier attribute-move fix checks source removal and destination
cleanup with the pre-existing volume error bit and log messages. Keep
that fix independent of the new reporting helpers for backporting.

Replace its volume-bit updates with file metadata reports. Report the
source removal and an independent destination cleanup failure after
releasing the destination search context, preserving the return errno
and both diagnostics.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
Changes in v7:
Rebase onto ntfs-next 660cb7022966; retain the v6 logical change.

 fs/ntfs/attrib.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 1a76ea32e157..d32016b966cb 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3837,11 +3837,11 @@ int ntfs_attr_record_move_to(struct ntfs_attr_search_ctx *ctx, struct ntfs_inode
 put_err_out:
 	ntfs_attr_put_search_ctx(nctx);
 	if (remove_err) {
-		NVolSetErrors(ni->vol);
+		ntfs_report_file_metadata_error(VFS_I(ni), remove_err);
 		ntfs_error(sb, "Failed to remove source attribute record");
 	}
 	if (cleanup_err) {
-		NVolSetErrors(ni->vol);
+		ntfs_report_file_metadata_error(VFS_I(ni), cleanup_err);
 		ntfs_error(sb, "Failed to remove destination attribute copy");
 	}
 	return err;
-- 
2.51.0

