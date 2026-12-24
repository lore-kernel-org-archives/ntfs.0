Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125497;
	b=izJFK4J7SRCfQKM9C3iJbjeVYV6EZIbB8Z/CeVjYQMcWCgSm2EI8VX7Kiifd4nm9sYf4
	 //lPABIlNiAoU3QybbA+TIWjJ52yoisqQT0MgdhH8OqSbXfAW5jxMZ3Phi5FSY0LgSRf/
	 yF/6KQgJ7g1lNeldFqRTE27M9ZTA7BDs8ntuk0bWgOxxQx+606dzVVB8wxuzdeghGYyxk
	 y2oBvMghXs8XnMT4Y8exF16dx1ebPDR07xYpEJ2VUB8dAb6UDdgqhiPhw49QHxHW13UV4
	 bu6f0emogNdmx/ugv6HFhzFq2hTR5IC27QSpFrEsmaba0TwUl/+3kLLaBGZE3JROtyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125497;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sG3CqVul9ZyCJwdpRs4NX4dtN+JEJjSM5RVPuJY4sFM=;
	b=lgV0Cx+yg7IFte4WXGeFPE+/Ax5Xv6ODBgmGOvgBcePHRIEj9jMadDCwUGAx6OV4G2kQ
	 8FpdKhVVKcLWMFGzvhacAUPui432FLJNOFLvtNLH2iLOZ1xTdTeVDjT/knj0Iy0dCJdtU
	 t7+fUuZ4VRARufLTIjBapYOo7oqKg8Ufe3lSyztxvoa4VwN7yi9Hg0aO9umNlPL7T2Mgh
	 HyyVFt9SWRrGyiy42U1gh9jc/Rj058dlHd8n19l31mdeVHwh4S3HAYvYPyNXJkNXwzHTs
	 fWRWw/c0vRsv2RJc6GlDew1lGPn9g0NhPnMFo0YL4k/g4nQ6EOqNC6raDdsZsS0dobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xakS5hvL;
	arc=none smtp.remote-ip=95.215.58.229
Received: from out-229.mta1.migadu.com (out-229.mta1.migadu.com [95.215.58.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB605606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 15:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB605606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xakS5hvL
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=NuSIjmlO/yjVB6kulZ65Kpgg/l+HD6uRWegXUnINyTM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798125494; v=1; x=1798730294;
 b=xakS5hvL13y/1jPjPwWI6D45tBsVrfF4BkE8TDQsfOfTp5pJe2M5H2oecrTOx98FIwpUUGl2
 7dGyaGdQ6exE4+udcGMfiA1jzwQ/YU+GaQ3XSLHH03MNDkqCdzqDkgWtdllHXEcavpx7GcbbX8H
 9I4MOHZnsjVL/LStgIaaBGrI=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3a97fde29ec38309;
	Thu, 24 Dec 2026 15:18:14 +0000
X-Mizu-Trace-ID: 3a97fde29ec38309
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH] ntfs: enable cgroup-aware writeback
Date: Thu, 24 Dec 2026 23:18:09 +0800
Message-ID: <20261224151809.665945-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: Baolin Liu <liubaolin@kylinos.cn>

Enable cgroup-aware writeback by setting SB_I_CGROUPWB in
ntfs_fill_super().

Normal file data writeback in fs/ntfs already goes through
iomap_dirty_folio(), iomap_writepages(), and
iomap_ioend_writeback_submit(), which call wbc_init_bio() and
wbc_account_cgroup_owner(). Without SB_I_CGROUPWB, inode_cgwb_enabled()
returns false so dirty folios attach to the root bdi_writeback and
writeback I/O is charged to the root cgroup instead of the cgroup that
dirtied the pages.

Metadata writeback ($MFT) remains attributed to the root cgroup.

Fixes xfstests generic/563 on 512B, 4K, and 64K cluster sizes.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 71c62314c226..104a857a8688 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -2762,6 +2762,7 @@ static int ntfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	sb->s_maxbytes = MAX_LFS_FILESIZE;
 	/* Ntfs measures time in 100ns intervals. */
 	sb->s_time_gran = 100;
+	sb->s_iflags |= SB_I_CGROUPWB;
 
 	sb->s_xattr = ntfs_xattr_handlers;
 	/*

base-commit: ac9b790b8ed2d225382caa0d815b68bcdf4bac1e
-- 
2.53.0

