Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370597;
	b=m/FLEoYfSDlFbIYbe70S6XbNGUR0/UoGNXzaDn96zJJ+wJn/OwwS3fcU1HIaqxQK8KdX
	 5aHQCryuOb6hVRZud1jAvVEIcggF3tEu/DxHw5zeSiEcVTrCT4yXg9LgBFAL2px8A+ITa
	 FixWbjIbQNHpIvIWHntNK7KQc82n58ZGksTPdn1SlPjsKKZ6LVqChhEX/TgzFheHDg4ru
	 tEYc8TjMNh1BZz/QVEFzHN5P6/IHRvn+tiHnbs1jmBEtdx2C4xRjiJ7iDLBsfHFjr3vks
	 OBkEi7yQGBqaEMefM26sADDDU+EGiPd0g+D/jOCbNuA4PraylmVb+3C3RBtwJL4NtPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370597;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=TpYqqjzjFU3YiyTCKvTybUP2ATsFy0SKYp94r0qO1Lo=;
	b=rOUr8nvARpnPBTatPE4ekTz9NIWizqghPLFzA93yXISa1IMPze2g0/vDelUPhKqGK8Mg
	 Fl9RlKd7ZhLAGmAhnAb/PlTIXHQURdy06UNSdRbz/i46gkPMUdOwOQ2jGGmcdVY49nFRn
	 lIDyy4P/HPYuY6MDWmIFpL5YoHw60HjU2MTAYzQCLXlVYmzqMuqU6yzuOjhaaEjG1NR6B
	 qml6NCFyjTjzs2RwoLesyH+JOM//luDqjpWJAptffArj0oc2eNegYVw+E6MMwk7rY1n7h
	 YDwXy9SeejMDcG6L4R5ylTZ1U3Jxzjg/5B5TMS5b/zhUqDz0eEvK6ig4Z18aIRxMZ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VPwplVbZ;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4133606A335
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4133606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VPwplVbZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Tp
	YqqjzjFU3YiyTCKvTybUP2ATsFy0SKYp94r0qO1Lo=; b=VPwplVbZ00WEDzWsjO
	b2Ql1PhUZd/4/Vaq1EchoSu6y3Nfdqp1DsXNJAF/hlB7+M1z+OBRV6GRmLR1jLLz
	H7ZZDnAaSwlBVzmxx/jTOynWB/YKcJJj9mAAbcfjyGw/mtaPW8QBJmB1m5IMvN/s
	ZZh0D8yiEiQAnjmf0qROUWXC4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHQ4GUcBJrYj1wJw--.8797S4;
	Fri, 04 Dec 2026 15:49:42 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 02/31] ntfs: preserve compressed I/O preparation errors
Date: Fri,  4 Dec 2026 15:48:55 +0800
Message-Id: <20261204074924.3927421-3-wangxuewen_ky@163.com>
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
X-CM-TRANSID:PygvCgDHQ4GUcBJrYj1wJw--.8797S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFy7uw1fCr1rGF4fuF47twb_yoW8ur4Up3
	ya9rWkKw4xX3WUXws7ta1Y9F1xX3y8KayUGr4UK3W3AanxKrn2qF48tFn3ur40yry3Xa98
	Za1DG3y7GrWjvaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pNsjUiUUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbCzhegiWsScJceUgAA3i

From: Xuewen Wang <wangxuewen@kylinos.cn>

Compressed reads discard compression-buffer allocation and runlist mapping
errors at cleanup, returning EIO instead. Compressed writes also replace
mapping-pairs update errors with EIO.

Save allocation and mapping results before cleanup and return the original
errno. Keep EIO for an invalid runlist result with no more specific error,
and preserve the result of updating mapping pairs after compressed writes.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
Changes in v7:
Rebase onto ntfs-next 660cb7022966; retain the v6 logical change.

 fs/ntfs/compress.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index da6cfac13d3b..416d0fd8a0e2 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -595,11 +595,13 @@ do_next_cb:
 	nr_cbs--;
 
 	mutex_lock(&ntfs_cb_lock);
-	if (!ntfs_compression_buffer)
-		if (allocate_compression_buffers()) {
+	if (!ntfs_compression_buffer) {
+		err = allocate_compression_buffers();
+		if (err) {
 			mutex_unlock(&ntfs_cb_lock);
 			goto err_out;
 		}
+	}
 
 
 	cb = ntfs_compression_buffer;
@@ -643,7 +645,8 @@ lock_retry_remap:
 			 * duration.
 			 */
 			up_read(&ni->runlist.lock);
-			if (!ntfs_map_runlist(ni, vcn))
+			err = ntfs_map_runlist(ni, vcn);
+			if (!err)
 				goto lock_retry_remap;
 			mutex_unlock(&ntfs_cb_lock);
 			goto map_rl_err;
@@ -854,6 +857,7 @@ map_rl_err:
 	goto err_out;
 
 rl_err:
+	err = -EIO;
 	up_read(&ni->runlist.lock);
 	ntfs_error(vol->sb, "ntfs_rl_vcn_to_lcn() failed. Cannot read compression block.");
 	goto err_out;
@@ -874,7 +878,7 @@ err_out:
 	}
 	kfree(pages);
 	kfree(completed_pages);
-	return -EIO;
+	return err;
 }
 
 /*
@@ -1467,8 +1471,6 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 
 	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
 	up_write(&ni->runlist.lock);
-	if (err)
-		err = -EIO;
 	goto out;
 
 free_rlc:
-- 
2.51.0

