Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270778;
	b=C3j4JKHMOGF0Sfte/oDF1uRzl7OfW40+wOsSpURXorNNuTRGc5/yI1S+rvoZLnp/6gy7
	 qi0gYi7z2zcJ+bGh6Q02dVjfaxC5IjvzJU3eZeF/Z2PTBMIrSCAEo5WtOzOvkT8qXayCR
	 iiqs+B8bvYp9YC8najRS8S4vobeIA4f2LHfj58wU7JdKtcM3b4hpJWBhjniOUz5VzU/EA
	 COy4DvjFjRREQM0FSIVqiUiqH3hrFylp8w+Ccgrw894FX8ZSHRyzdLfFcLRHVsSAa6m3H
	 308YdmGntQ3ih2yzPTasKUSXLT9F5i5Nq+jgEIfGh4uFtu+67m3RXzoSlQ/gyZrl5QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270778;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=72uI2hNPFC8P6BS0nWrvt+wi4awxodaDPzL342gRkxE=;
	b=Yq3J05syi+4y6v1MveoPvOM4WPvI23EATzOP3dyp6D2QcXDupahz8MSBCWamSev0ZeDT
	 pEJvGAfQKEQyV+tHL8xSxHLoK4ZKLAIiUusQ+Y10eNi07KJZxSOm8qfiG28tdz2uWbLRJ
	 sbsn+GqcS00xmC8K4/Hbu+KqaPy5QkM7zDM6ub+5XJeVduUJtmrPVHmPk7JifYa+AqyDN
	 AXPcyzyI/uar7bS5UmvBL8AidhuxgyZclltYsw6VNrA9CSzXS25OcYfCKs7MrKVdwJIA/
	 lrtNyXKvzwE9UZqcULkVgBB454joe/00fdn5oF9yJTDdcu83L6gufweq1oXJpXf76BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DZ9QNRfn;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71AD606A32D
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 04:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DZ9QNRfn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=72
	uI2hNPFC8P6BS0nWrvt+wi4awxodaDPzL342gRkxE=; b=DZ9QNRfnXFptFPPaP9
	C4sh3TI4BtR38IQwcmV5TKmXx3+fQVp1TNNHDtWXMpLiIFAmnyQW+5N9ppuAOaQy
	FAo4sDfvRlT3z1IcxPuw02HXLAIClaONUNDMftOa9VbM5BJikNHlO08Wgh+6KkNP
	jKPrmK9N3OlnFaiHtiPC5BDK4=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3F7Cp6hBr4BFFJg--.15232S6;
	Thu, 03 Dec 2026 12:06:06 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 04/13] ntfs: allow vmalloc for large runlist backups
Date: Thu,  3 Dec 2026 12:03:43 +0800
Message-ID: <20261203040352.1161120-5-liubaolin12138@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203040352.1161120-1-liubaolin12138@163.com>
References: <20261203040352.1161120-1-liubaolin12138@163.com>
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
X-CM-TRANSID:QCgvCgC3F7Cp6hBr4BFFJg--.15232S6
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy3tFyxAF45JF1DZrW7twb_yoW8JF4fpF
	9akryktw1UXw1DGa1q934v93WrXayDCa1Dta4qqw4akFnxJws7t3ZxKFWIq3W8KryxAr40
	qryUW3y7Zaya9rUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j4BT5UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g7Ej2sQ6q4JNQAA3s

From: Baolin Liu <liubaolin@kylinos.cn>

ntfs_attr_map_cluster() backs up the runlist before merging an allocation.
With sufficient fragmentation, the backup exceeds KMALLOC_MAX_SIZE and
kmemdup() triggers an allocation warning. generic/299 with 512-byte
clusters reproduces this with both order-0 and large-folio kernels.

Use kvmemdup() because the backup need not be physically contiguous.
Both normal cleanup and rollback already support kvfree().

Fixes: 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ee6b6bcac1d..17854043b716 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5498,8 +5498,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	lcn = rlc->lcn;
 	clu_count = rlc->length;
 	old_rl_count = ni->runlist.count;
-	old_rl = kmemdup(ni->runlist.rl,
-			 old_rl_count * sizeof(*old_rl), GFP_NOFS);
+	old_rl = kvmemdup(ni->runlist.rl,
+			  old_rl_count * sizeof(*old_rl), GFP_NOFS);
 	if (!old_rl) {
 		err = -ENOMEM;
 		if (ntfs_cluster_free_from_rl(vol, rlc)) {

