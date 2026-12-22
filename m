Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957441;
	b=gQxrULc+6pPmMAre5lC1g8lUuZc4WB5Y0WMcDbPN24HW7SZflKSRu5i0Nwn+u+1KHTt8
	 C4/HARxR+Co/oYYZK4e3MND/btw2lFzISgrGqtLTshMe98h4u1yXU89Sa+5xvtDiZwERj
	 zrSIYxWyI4ywTZCsVSW1nA6HlXyMCI1iiZ6jg3lP4tOopD7RRl3xaaFtsIETXSTY84h7t
	 3WX5kz2BL1hTPY+ddCu3WhhE/XFHVmQXe3eFoHUtODQOVccUWf8H9PjcGDr01oorFKY0h
	 sT7tfxHuqIjLJVfuO1dWNvBp0gARU/ab8/EFaSBeCu9DZW1ToCPnDSPeLaJlduf3L1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957441;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jawcdn2XWgTIGaJ1iwgKTd6w/7DxdR85sFcJ/GYmXbA=;
	b=TTFNW1tf/u3cI7KfDuGrVA5LcXKOoNRgk96ZGIwFLeYEz6lJ3jDqNEc67oTZNJJhvcVW
	 9o+SKj0VcONYs6G6Jfoe7K8UHdAd/zubj+fdwGpD3JshLOq7D4xFOT5K9rtAHV6zLUPCJ
	 2MlwRYyf7tcTo9W4AW5xeHXhSLRexklteKeOhJlMIBxMsPWTELrwj+ktHeJAyuLI707ZB
	 LXuNZauwJkFsxOWBTCt7+QH+rsnUrCuMyCueqkJR1fbV+lGpPSWwqRb02BeSuKupGvx2x
	 g6POmuV8awV/Xw/OFuB9pXHKeCtPpgRuxFKcgx7bHKnz+qglJbNr8qhwuyQzsvokM0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwMeaUiI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDD9606A337
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwMeaUiI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957441;
	b=3bvG92qsZE5k+RLt6rb+wVHWMaMbuqd3k0OuoS6iP0TGQCjGNfGya1HKpO8CbrF1Q84a
	 1SLsiI291SVV9J1kcTlmyIYfuysf2ZdO7CjbQiRZULyAEDbslqmQDlhOU61y72GaNCAKK
	 L1M7KZmuICrD6b+ImvclvGWecqfSrwJbUcZyu4XexRc4FOCyGf4gWsZcGA1jBtQXv/Ey3
	 uZMvCyoxmgUT6N5IpfbPa5Ii6r9Ywi2Kj1rL3pN2MIdJYcRJRXhGWQjd0qUhsl/mCqTCH
	 ULNLwqY2qnMQ4VLTRneZ7YUDmUhMEPl5PZYYBN/k8EEWaGdUwIco5w8Wve+ws1T0uEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957441;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jawcdn2XWgTIGaJ1iwgKTd6w/7DxdR85sFcJ/GYmXbA=;
	b=KoeUcBEwobKhJCimuLQI/Wk+7Mng1JAay+RQWn9j+jxundz2ZPhlEbiSChe91Vs/BA/Z
	 XBTG9VF0TljyW67syar+7VsAFnobXhY6HkzkRa+0lkffP1JVK2kjliKbuCvYV1rp/vXaF
	 krVgcZu/j2QPsGgwZzUBMCuUK4kWIOa67f26tXTWHFpvkhmOMgfEbJE/hJehDlYOUzArR
	 gaK+1T+59QvbWdu/x0MkP40THEZ72Jqv3JFSYN9/E2bgfX9NCmMTt8BQWpjUIAwWJUBc2
	 Ew8kZMV3kuHMqRQW85XUwudB8q8cuE2ZxZVdh0M0Q58gGCQU+jDhtALIUQHCq2k6OLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D30A71F000DB;
	Tue, 22 Dec 2026 16:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957441;
	bh=Jawcdn2XWgTIGaJ1iwgKTd6w/7DxdR85sFcJ/GYmXbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CwMeaUiIvc1HKonYJ04cNIYoIfZpk9lEpQ4V1Hs8OYgJ+l7xwlXCf1Kh1sCo8M12M
	 QpOmCsfe4znY3Qdqg7AolEYoPINtLsCvXfs7Z4BzKf+8psXHpyel5iidTG6LEuNn7p
	 G3M5D5pUuXOVP5BJw++x3EVJsEaQ7cFdDa7ME80KkP5yBIThIcTr8MpEE4HJNAdKM3
	 xiBzZvAxAbBKNKvL8CQ11o4pwKr7alMg7NI/QCiLr6BgBDUyIp9ppv2mmlY2cHNSt7
	 yD1I32Pmf5s7pFJkuzQ9xKYtZPevlToT3nsW2sIKLT8FmHfo3bq40+uYimyDGclDny
	 ySXDlfIY4AuuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5BB08568CC;
	Tue, 22 Dec 2026 16:37:20 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:18 +0100
Subject: [PATCH v7 2/9] ntfs: keep attribute writes out of filesystem
 reclaim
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v7-2-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2779;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=VRCe0ENJL+He0LHCJkhgShbQOF7OmOjjAi4Mz/Fz5Ts=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5bZXO042N5742+nEuM5eb8Fhy7I4/4fSHf9PWC1bd
 +hvyMzvHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiIaSgjw6nQQ6b7H/74yftk
 TqrXk1XuRV+F5DerSDR+Yjv5/dSkoB8M/50vZ9U1fLtq6l1a9yj//sySCd7bT0/RqBaW70naMe/
 4Bk4A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_inode_attr_pwrite() allocates page cache folios with __GFP_FS, and
most callers hold an mrec_lock. __ntfs_create() and __ntfs_link(),
for example, hold the directory's mrec_lock while ntfs_ie_add() writes
an index block. Reclaim can then take the mrec_lock of an inode that
it evicts.

Run the write in a memalloc_nofs_save() scope.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Reported-by: Baolin Liu <liubaolin12138@163.com>
Link: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/inode.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index e2618ef8426..40327e18c01 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -9,6 +9,7 @@
 #include <linux/writeback.h>
 #include <linux/seq_file.h>
 #include <linux/mm.h>
+#include <linux/sched/mm.h>
 
 #include "lcnalloc.h"
 #include "time.h"
@@ -4117,7 +4118,8 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 	return ret ? ret : written;
 }
 
-s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
+static s64 __ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count,
+				    u8 *buf, bool sync)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *base_ni = ni->ext.base_ntfs_ino;
@@ -4221,6 +4223,34 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 	return ret;
 }
 
+/**
+ * ntfs_inode_attr_pwrite - write to an attribute through its page cache
+ * @vi:		attribute inode to write to
+ * @pos:	byte offset in the attribute
+ * @count:	number of bytes to write
+ * @buf:	data to write
+ * @sync:	write the data of a non-resident attribute back before returning
+ *
+ * Return: the number of bytes written, or a negative error code.
+ */
+s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
+{
+	unsigned int nofs_flags;
+	s64 ret;
+
+	/*
+	 * Callers can hold the mrec_lock of the inode the attribute belongs
+	 * to, for example of a directory while ntfs_ie_add() writes an index
+	 * block. Reclaim takes an mrec_lock when it evicts an inode whose mft
+	 * record is still dirty, so keep the page cache allocations of the
+	 * write out of the filesystem.
+	 */
+	nofs_flags = memalloc_nofs_save();
+	ret = __ntfs_inode_attr_pwrite(vi, pos, count, buf, sync);
+	memalloc_nofs_restore(nofs_flags);
+	return ret;
+}
+
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra)
 {

-- 
2.56.1


