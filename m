Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783936;
	b=sQ4+MgXFWG8v8j5wsmIOzsJB4iA8k5g8Gu4KJiUUJZoMomwCIaC9ESP3VOMvujuF00bu
	 SjGnXee6buyxC1Y+IxaCA1QMgAogIFcN4dKsc3FCmOQoYCeKkp8n9r3nkHih/UqVwDgOc
	 I44vDYnBy/Gr1oVqUNca7wX3GxZeFQpDOBtoL7dP9yOh8Ge+7rGVP8VpMNBpSNNQbm/2/
	 UpIAh2olVD37kAwmW0XXKm9yYP5VsJwysKQv6Re3D4dwENVcBZsoeq0PxyJrDZdC7Sn94
	 +wYVeEcjpDCbWKx/Lz5pg3+Lmo1pBVGmOpASoN8Yslw2WlkuLDMMX3LFON21DHZtsKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783936;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=dHbxG8ZJ0swnkvW/RU1WKV6yg2/yj5wUEkY62UUvFv0=;
	b=uoS2IdRCtEaANMDRXZF2XUtqqk8yweoxtBuxh7vyLoKWwVzVJOplJiMvosAhrRfNkmgx
	 i0sW8rmFfL0od9ZpqqgtorWRZF6pxtO5HqCLTY2s1YkSxQTonNk2R0OwAW6zCH2ythl50
	 6wlJdiiBPk4hZ7J8wYKV3I9S0f6kks4+D3UABdmyqFU83xcnEolE/DgwF08WHFcfxrJdy
	 90lB1bFcpWsjLsi59tzVAm0L80s1AnLBRU7IvK8ASAWpwNXHQlGA7N+B7nCsJWeY5AIdA
	 Dnk+I7ErqXng/1TXWyroh6mU4qMU2ZSEH4ilvKHgTHmAave+Z1u2crRzrvElf2erSOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=prD2oKux;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965BD606A32D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 965BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=prD2oKux
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=dH
	bxG8ZJ0swnkvW/RU1WKV6yg2/yj5wUEkY62UUvFv0=; b=prD2oKuxioW/UG1/+I
	Uq+GdsIg8po9/5xwU8iQFsI+sdaEkq2ZKau2iMLf2wnKsK6+5vqtyQCH3TNMSgSl
	N3VHmSMM34EW7urEoydbdJJYyBAPyRn7BqAunkpyJ8BZrKS4gVwdDD2ofLew7WI3
	IbE9wAnXnrkX05vOhRSFMqB20=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBHrHgzvxhrjY9+Jg--.7380S2;
	Wed, 09 Dec 2026 10:38:44 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 16/16] ntfs: document trace event coverage and interpretation
Date: Wed,  9 Dec 2026 10:36:10 +0800
Message-Id: <20261209023610.1469006-17-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209023610.1469006-1-dand_wu@163.com>
References: <20261209023610.1469006-1-dand_wu@163.com>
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
X-CM-TRANSID:PCgvCgBHrHgzvxhrjY9+Jg--.7380S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFyxCw43uFW3Cw1DJw4Utwb_yoWrGF18pF
	Z5C3s3Krn7X34xKrs3Ka12gFy5urWrA3yUtw1kX34aqF1DJF1FqFW3Kr15Zas5Gry5AasF
	qr42vry7Wry5ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jnHUgUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RTddWsYvzSq6AAA3v

From: Dandan Wu <wudandan@kylinos.cn>

Describe the NTFS event groups and fields, with a tracefs collection
example. Explain how to combine them with iomap/writeback events and
check for lost records.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 60 ++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/Documentation/filesystems/ntfs.rst b/Documentation/filesystems/ntfs.rst
index 635301117807..ea5be3e96f58 100644
--- a/Documentation/filesystems/ntfs.rst
+++ b/Documentation/filesystems/ntfs.rst
@@ -11,6 +11,7 @@ The Linux NTFS filesystem driver
    - Utilities support
    - Linux file attributes
    - Temporary files
+   - Trace events
    - Supported mount options
 
 
@@ -78,6 +79,65 @@ Named stream ioctls cannot create or open streams on an unpublished
 temporary file. They can be used after the file has been linked.
 
 
+Trace events
+============
+
+NTFS defines events in ``fs/ntfs/ntfs_trace.h`` and instantiates them in
+``fs/ntfs/ntfs_trace.c``. With event tracing enabled and the driver loaded,
+they appear under ``events/ntfs`` in tracefs. ``CONFIG_NTFS_DEBUG`` is not
+required.
+
+Events cover fsync, cluster allocation, inode/MFT operations,
+namespace/index/attribute operations, LZNT1 compression and volume state.
+
+Device, MFT record number and attribute type/name identify NTFS streams.
+Attribute and index names are hexadecimal UTF-16LE bytes. No file data,
+EA values or index keys are recorded.
+
+Reservation events set ``has_inode`` when stream identity is available.
+Allocator-side releases have ``has_inode=0`` and zero/empty identity fields.
+
+File ranges and compression sizes are bytes; allocation/runlist VCNs,
+LCNs and lengths are volume clusters. Index VCNs use a cluster, or 512
+bytes when a cluster is larger than an index block. Readdir positions
+are directory cookies.
+
+Entry events record requests; exit events record identity and return
+values. Requests do not imply success. Allocation and mapping outputs are
+valid only when ``error`` is zero. Stored LZNT1 sizes include allocation
+padding; check errors before using them.
+``ntfs_mft_write_end_io`` reports the containing folio range, not transferred
+bytes. ``ntfs_stream_create`` records attribute creation attempts through
+both pathname and stream-write ioctl interfaces.
+``ntfs_mft_map`` records mapping attempts when the record is not already
+mapped. ``base_mft_no`` is ``0xffffffffffffffff`` when no base inode is
+supplied to MFT allocation.
+
+Use the generic iomap and writeback events for ordinary buffered/direct I/O,
+mapping results and writeback progress.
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
+filters on numeric fields such as ``ino`` to limit output. Raw UTF-16LE
+name arrays do not support tracefs string filters; dentry and EA string
+names do. Check ``per_cpu/cpu*/stats`` for lost events.
+Event names and fields may change between kernel versions; tracing tools
+should check the running kernel's event formats. See
+Documentation/trace/events.rst for filtering and trigger syntax.
+
+
 Supported mount options
 =======================
 

