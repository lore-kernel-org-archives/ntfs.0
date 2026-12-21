Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846887;
	b=bDIAEZS+lOJQU7WC6M8xtfY3pe49D2XeG4OliFIir126e2JWUrR1Cq+znmB93j0ixomr
	 SoLVYRALHdSI15cSW7Nrbe28kSho9B4+yKtzEjMODcsecW6Q+ccQEENcYOMBU8j5xSOXz
	 zj+nzsA6xA1M7fOcm55adf/NqY6i0MXe/YBaLkJDl3N5k+Vu4zg7z6IQnQMtI39b3Qjga
	 4OsjaN+rJjj8rs0nZFhW8G2wq+9CsagFwAHLrQ9CJaAfEwKYbXo0Vr0e8KZDhRBWzTVgs
	 ApkQLHrIirLJC1HMwq8ZPL02yQnxO1C4e4z5VQlesN3dkTXUhkXzmcFDP8W9ccVNF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846887;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=JB5TMQnYJunXXq+VBeq1q+mXmsYJ3LNf3yvCWV+So7o=;
	b=XhiExdhxBu+cUvmkwvyDqRS95F5YVgeo4mHvrh7KVowFho65d3lFNf27AnVcHLyMa/M2
	 gg1YOvQz3Xx3xaNk0EBmDDlq5C2PQy2dxQFsGWfCx3leULFaiNSKx35LLPy/2cIxFf+7c
	 tJibdbp0Crr2zfSQdcBgCquwblZat1RsKRCVhxkaN35Mgyhgw/F08KoNLbZho3aTKlVCO
	 6HDZqbN6tmNctjA/v/62JruusyhnY9tWV/ZD8rKNZHcDocJBfLNycleGU9vk0KpJi+YYj
	 TqEoGhasokQI4n9iu8fn0OtuL2FQhUJRr5Zdiys62Ew0qI2CskwRJD948FZKHJuNnBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T+RZ1LAn;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1DC606A335
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 09:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1DC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T+RZ1LAn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=JB
	5TMQnYJunXXq+VBeq1q+mXmsYJ3LNf3yvCWV+So7o=; b=T+RZ1LAnvVb23fqGSf
	dkWMnbjtLRKCPTcP745Se0kWtkpc33XNOutGAb7bk/A0fjkxTgOYnFB/HMdk4lxo
	rm24dtzaVL1wXAPmz0WCTx8uHgbYKplFTdwwSEvHZrHUIybBsg9VgX6qpvspSGtx
	rKNX2vA2IDaQOQ+mZb4ataXhg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wCXcyBX9yhr5CETQQ--.6910S2;
	Mon, 21 Dec 2026 17:54:32 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 16/16] ntfs: document trace event coverage and interpretation
Date: Mon, 21 Dec 2026 17:52:07 +0800
Message-Id: <20261221095207.2997647-17-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261221095207.2997647-1-dand_wu@163.com>
References: <20261221095207.2997647-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wCXcyBX9yhr5CETQQ--.6910S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFyxZr17WrykJr47Ar4fKrg_yoW7JrWUpF
	Z8u34fKrn7J34xKws3Ka1UuFyruFWrAayUJr1kJ347XF1DGF1jqFsxKr15Zas5GryrAasF
	qr4j9ry7Wry5ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE6wZ5UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hj4kGso91jjPwAA3q

From: Dandan Wu <wudandan@kylinos.cn>

Describe the NTFS event groups and fields, with a tracefs collection
example. Explain how to combine them with iomap/writeback events and
check for lost records.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 70 ++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/Documentation/filesystems/ntfs.rst b/Documentation/filesystems/ntfs.rst
index 635301117807..f0cc2b72c645 100644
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
 
@@ -75,12 +76,81 @@ directory's default ACL. Unpublished files are reclaimed when their last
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
+including the count cleared when allocation failure resets it. Zero-count
+releases are omitted.
+
+File ranges and compression sizes are bytes; allocation/runlist VCNs,
+LCNs and lengths are volume clusters. Index VCNs use a cluster, or 512
+bytes when a cluster is larger than an index block. Readdir positions
+are directory cookies.
+
+Entry events record requests; exit events record identity and results.
+Requests do not imply success. Result events use ``int error`` for status;
+successful cluster-free, compressed-write and EA-get counts have separate
+fields. In ``ntfs_cluster_free_exit``, ``rollback=1`` means ``freed``
+counts clusters restored by rollback, not clusters freed. LogFile boolean
+failures and short index writes report ``-EIO``.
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

