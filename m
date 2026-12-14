Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226809;
	b=ZPy8bKE5OwqkKSWQBHTfLsFMl7Oj5slkAjIlWnvdjkAJiltAeyg5vcqZRHcrXfr7MY9i
	 JiXLj3UgcSyDd0+JqwMmgH2i2OOag1H0YufNov0PSA99mGpI0xY+Eexvka5fO9SQzFxNQ
	 KtY1v1WDLpHSc8xFzi+QlEFDWuQXNJBQ5iMYWzUDzbREH3cTk9pNsFzgHH/X20H/kNXTk
	 ojFMFannmPKpkwsJiGE4bPnoLq3E33SNLtSlX6HtAE+LsVsPRig22WA4p2QlW/BedqQIC
	 IeXqNqEp8on83TtPNUU4zgFhHVMqanOcX+Fi94sYk9NnY0ncQmKNgE1FrTfJdW5GeRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226809;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ae9dxsGTlNCg6tst2zc1/zIY0YrWog1QvXGxo9N/464=;
	b=jUJo6amSRVGtd1zEHAJU0dw0JeNjGOm4gWat68qlFMc+nmGrTC6rt7oRFRxb/k7Iv/xu
	 jr7BdLTEgO4tBAceu4NYjR9QgK9qrqPV9bzpJ3EgB3UAIAkoYOEKOpVHmpcFBH2bNGN/k
	 tOSs7rczb0TdnhZVegeXsjKl6htzXobNgrbyzXiQLSoWY+up0wlInvBaY9BfYJCieuYWX
	 1XEhNhYkczKzt3UOowB0cIAVQUZyRWD1e4iucpS0/gW4btQQwK5UOIpcLvVrxg7+ZwWep
	 0Eq5JozELrUerQ2fdf9hqFLtJw/APrd+M5iR76dULEkur3rPLvzjn/NV8wdEysfGD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="gTIeU/RA";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8B4606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gTIeU/RA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ae
	9dxsGTlNCg6tst2zc1/zIY0YrWog1QvXGxo9N/464=; b=gTIeU/RATl0UaKOhXw
	WdfwmXxGx5XvQbGGyd1tf6jHBX8NIvvknvkgGdys6Z5GrwpTapvApy7JXZGpYWr1
	mJl6PI3y43xb0HoLZhvA0tppbYaOvc1aEr2CM+7jCCRZY4r0bG+NFAGTp+q+mGEi
	pAgN7kSWoEL630YEWXf7jFFOk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3fyckgR9rkPGNOg--.48528S2;
	Mon, 14 Dec 2026 13:39:52 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 16/16] ntfs: document trace event coverage and interpretation
Date: Mon, 14 Dec 2026 13:37:15 +0800
Message-Id: <20261214053715.1367049-17-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214053715.1367049-1-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wD3fyckgR9rkPGNOg--.48528S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFyxCw4DZw4UAFyDAF1kXwb_yoWrtw48pF
	Z8u34fKrn7Ja4xKws3Ka129F1ruFWrA3yUJr1kJ347XF1DJF1jqr43Kr15Z3s5GryrAa42
	qr4jvry7WryUZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEhiSgUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6QgNpGsfgShEFwAA3G

From: Dandan Wu <wudandan@kylinos.cn>

Describe the NTFS event groups and fields, with a tracefs collection
example. Explain how to combine them with iomap/writeback events and
check for lost records.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 67 ++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/Documentation/filesystems/ntfs.rst b/Documentation/filesystems/ntfs.rst
index 635301117807..6c47ddaf001c 100644
--- a/Documentation/filesystems/ntfs.rst
+++ b/Documentation/filesystems/ntfs.rst
@@ -8,12 +8,13 @@ The Linux NTFS filesystem driver
 .. Table of contents
 
    - Overview
    - Utilities support
    - Linux file attributes
    - Temporary files
+   - Trace events
    - Supported mount options
 
 
 Overview
 ========
 
@@ -75,12 +76,78 @@ directory's default ACL. Unpublished files are reclaimed when their last
 reference is released.
 
 Named stream ioctls cannot create or open streams on an unpublished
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
+Release counts are the actual decrease in the volume reservation counter,
+including the count cleared when allocation failure resets it.
+
+File ranges and compression sizes are bytes; allocation/runlist VCNs,
+LCNs and lengths are volume clusters. Index VCNs use a cluster, or 512
+bytes when a cluster is larger than an index block. Readdir positions
+are directory cookies.
+
+Entry events record requests; exit events record identity and results.
+Requests do not imply success. Result events use ``int error`` for status;
+successful cluster-free, compressed-write and EA-get counts have separate
+fields. LogFile boolean failures and short index writes report ``-EIO``.
+Allocation and mapping outputs are valid only when ``error`` is zero. Stored LZNT1 sizes include allocation
+padding; check errors before using them.
+``ntfs_mft_write_end_io`` reports the containing folio range, not transferred
+bytes. ``ntfs_stream_create`` records attribute creation attempts through
+both pathname and stream-write ioctl interfaces.
+``ntfs_mft_map`` and ``ntfs_stream_validate`` record failures only.
+``base_mft_no`` is ``0xffffffffffffffff`` when no base inode is
+supplied to MFT allocation; allocation errors use the same value for
+``mft_no``. ``ntfs_volume_flags`` omits requests that leave flags unchanged.
+``ntfs_error`` includes the error policy and read-only state before error
+handling, together with the function and unexpanded message format.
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
 
 The NTFS driver supports the following mount options:
 
 ======================= ====================================================

