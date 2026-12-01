Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113822;
	b=13E5V8wMdAfBB0JTpjeYMGKs9maFTvWa4Z6sVvOTMo813jBTXvtYUcZ9C0wQGiv90WQk
	 J6NQEMdcmkfGoRcfu4r5sRw5DD6UFR2c+xBSlgyKnQL1N2M7IIUxeVAlurgRZ+ydQBWo3
	 DhwtdOW+42kIv/gwd4aiAfepZjzrQYaBKKvuZ25SjX5La/Y+YoLbTApKnJoLFSKReix85
	 vBZMQM8V/AIUPAXh5bHScBAHUExSt0jr0HNXxh6EU11FnjSxeOXiGcxzfNamWDSMiIWg/
	 7N/rZT5W1NKEXL6D7/8T/z9eI+PitBbC/tK0O559cU9SINMZvDYECZh9zaZj09x9D5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113822;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=JnBaL8nUlgLWYi5eJ7xho93P9IJcMK27Ay2gxNoRG0g=;
	b=YZir3cQawdtj3wUHBqbCZ2ZVHfWB91uRN4PsAKpT9AQ0MRjRnIGCFF0r//vnv8MOIjol
	 Xe19t7lMWUBXAU09MpJcvzZVUXcQUeHsOcaKjrr5LCHrx9VhElkiKGS6u2sSD32aTokZQ
	 XuOEqsgyNvZgBdogi6K3mYtOdEravepxDZCdlYAxXFNSgrj22GnlVe4pUuBn7Mdwmk8zd
	 2BrmiG51cXrwcXurvNJuV0k3ufhaNd4COfCx3edlFSIAuBppZKMwHjn0VCwwKwkdASgMu
	 M+7x1UUSwKN5EV3qa3oi8mH2EVphEnw8zsJANwAgLB87xi6h1T1+cCSbRSC6VNDbUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jLZWfjKx;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00CD606A335
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00CD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jLZWfjKx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Jn
	BaL8nUlgLWYi5eJ7xho93P9IJcMK27Ay2gxNoRG0g=; b=jLZWfjKxXguoEj+TTz
	uJN83Hs9XWjGNA80j+8iwj3iWmywpZf1gKBE4fc7EjcM6zUY3OhNNM0wUYFUrRkC
	ssbpJ0eahWEar6uV27YJCupvs6ATB9iRpHYl932PgKUcyVt0KnNnyvp+kFm0gIZX
	HHlWpYHY9WhMLJSOajf60fk38=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3j4ZyhQ5ryIYoLQ--.27921S4;
	Tue, 01 Dec 2026 16:29:41 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 18/18] ntfs: document trace event coverage and interpretation
Date: Tue,  1 Dec 2026 16:27:24 +0800
Message-Id: <20261201082724.1167008-19-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201082724.1167008-1-dand_wu@163.com>
References: <20261201082724.1167008-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wD3j4ZyhQ5ryIYoLQ--.27921S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw4UZryDuFyDCF1rCry3Arb_yoW5uFWDpF
	Z5u3s3Kw48Xa47Krsaya1xWrWru3yrC3yUJrn5X3yfZFyDAr1jqwsxKr1rZas5GrW0ya4j
	qw429ry2g3yUZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziMq2iUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RXcdGsOhXWPIwAA3t

From: Dandan Wu <wudandan@kylinos.cn>

Document event families, identity fields, units and return values so
trace consumers can distinguish requests, submission and completion.
Include a tracefs collection example, mount-time tracing instructions
and guidance on checking for lost events.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/Documentation/filesystems/ntfs.rst b/Documentation/filesystems/ntfs.rst
index 635301117807..09fd0510217a 100644
--- a/Documentation/filesystems/ntfs.rst
+++ b/Documentation/filesystems/ntfs.rst
@@ -11,6 +11,7 @@ The Linux NTFS filesystem driver
    - Utilities support
    - Linux file attributes
    - Temporary files
+   - Trace events
    - Supported mount options
 
 
@@ -78,6 +79,55 @@ Named stream ioctls cannot create or open streams on an unpublished
 temporary file. They can be used after the file has been linked.
 
 
+Trace events
+============
+
+NTFS defines events in ``fs/ntfs/ntfs_trace.h`` and instantiates them in
+``fs/ntfs/ntfs_trace.c``. With event tracing enabled and the driver loaded,
+they appear under ``events/ntfs`` in tracefs. ``CONFIG_NTFS_DEBUG`` is not
+required.
+
+Events cover file I/O, mappings and allocation, inode/MFT operations,
+namespace/index/attribute operations, LZNT1 compression and volume state.
+
+Device, MFT record number and attribute type/name identify NTFS streams.
+Attribute and index names are hexadecimal UTF-16LE bytes. No file data,
+EA values or index keys are recorded.
+Reservation events set ``has_inode`` when stream identity is available.
+Allocator-side releases have ``has_inode=0`` and zero/empty identity fields.
+
+File ranges and compression sizes are bytes; allocation/runlist VCNs,
+LCNs and lengths are volume clusters. Index VCNs use a cluster, or 512
+bytes when a cluster is larger than an index block. ``ntfs_index_reparent``
+uses -1 for the root. Readdir positions are directory cookies.
+
+Request events do not imply success; entry ``error``/``ret`` fields are
+zero placeholders. Result events report helper return values. Check errors
+before using mapping outputs or compression sizes. Stored LZNT1 block sizes
+include allocation padding. Writepages exits report submission; completion
+has separate events.
+``ntfs_mft_write_end_io`` reports the containing folio range, not transferred
+bytes.
+
+As root, with tracefs mounted at ``/sys/kernel/tracing``, collect events in
+a separate tracing instance::
+
+    mkdir /sys/kernel/tracing/instances/ntfs
+    cd /sys/kernel/tracing/instances/ntfs
+    echo 1 > events/ntfs/enable
+    echo 1 > tracing_on
+    # Run the workload on an NTFS mount.
+    echo 0 > tracing_on
+    cat trace
+    echo 0 > events/ntfs/enable
+
+Enable events before mounting to capture inode loading and LogFile checks.
+Select individual events through ``events/ntfs/<event>/enable`` and use
+filters to limit output; check ``per_cpu/cpu*/stats`` for lost events.
+Event formats are not a stable ABI. See
+Documentation/trace/events.rst for filtering and trigger syntax.
+
+
 Supported mount options
 =======================
 

