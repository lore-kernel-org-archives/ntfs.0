Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116148;
	b=lQmhBGK2t78etT6/JmUZxr824QMOfYNd5ajg60KXkLIwIIJWWX4fr/QLYyZOaSrqpXJz
	 VL4SjeKhJ0fB20vwDXlZugRmvXMo1RDT5wipaEhXf7EkB/StGFiK4Z9nIUXT+oHHKn7EX
	 dPK/JipE76+CEw+77kU2VNAtg8oJW6JE7XtM+SLINkB0WW48xTc/ybZXFPmas4RQDaDkU
	 IWQsECEgDovzo8V7IFU2c9hGYGCS+C4KIWR4ehC1jjout7LVV3PKmFJL6I3xETUmJ508r
	 O1UslA7y1kxG2A8GmV32GmY+hvaKOrPfOynqlISCsbRE8841Q/vzrz3tdRuE6y2E9AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116148;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=yWv6ovfsm4yPwJC/CjSZ0jtaELDGudVzmcJkalZq0sQ=;
	b=5daMqSibxVl53hpW8dq76cXf/IjmeevjcbYBy3LtPvh/7K0iHzZMM6w3G+DBkpHVSZ1p
	 BOat4Pbb+nEKLUD3ZpvaqqX22FijUA3hcyGzHJgAG3lJg/rYbVjlmzy2LKI6qekzGU/ls
	 jJkCuhK0ZXzJ8zPPXbiptksmXGyfJtLNrFVbwez8dsDeV/nMDIZJSKMOZkb4gLEgbY2wJ
	 gify2hvQJbG1zl00zz5rqNRsEkBQHmsT42O+Ma+OtRSrn5eXj1zLR4n66ofY3e6bUDgWU
	 N1iCBgLbksX4jqNe5y09hSkSIijUqfkX5moBB7+HOkz4WK6t3m4d7bdg0hKtWjRk7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mwQzE0T1;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D725606A31A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 09:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D725606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mwQzE0T1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=yWv6ovfsm4yPwJC/CjSZ0jtaELDGudVzmcJkalZq0sQ=;
	b=mwQzE0T1FiBVjZnvpX+TuW52P1HfUgSJSivaMer++rElcsi9d+MvDnBX5l1put
	SXI0Bfj9zXxVqdzxUsFKYayTXac6LrNijbITqEnL1Fj3fnFZLAUytOjbVP+CzavO
	AlPHrSX9d1O+2L6wf8aBQS+Th5HuFlTXicRdzMNUiQT9Y=
Received: from [IPV6:2409:8900:1ec4:9e84:6cd2:9e29:d7b8:f50e] (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgA35Cyajg5rRxFnJQ--.4944S2;
	Tue, 01 Dec 2026 17:08:44 +0800 (CST)
Message-ID: <14d0fa8d-650f-4d14-87d3-2125ee073624@163.com>
Date: Tue, 1 Dec 2026 17:08:42 +0800
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 00/18] ntfs: add local trace events for data and
 metadata paths
To: Dandan Wu <dand_wu@163.com>, linkinjeon@kernel.org, hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, Dandan Wu <wudandan@kylinos.cn>,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261201082724.1167008-1-dand_wu@163.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261201082724.1167008-1-dand_wu@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgA35Cyajg5rRxFnJQ--.4944S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GFWxtw15AFWrWr1UZFy3twb_yoW7uF43pF
	Z7A3Z5Kw1Yyr4Ikrn2qF4jg3W09as5G3y7tr1qq34fZrn5GFnYqFWxtw10vFy8ArySqasF
	qa1j9w47Wry5ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUwJ5OUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6h0p82sOjp2WhAAA3J



在 2026/12/1 16:27, Dandan Wu 写道:
> From: Dandan Wu <wudandan@kylinos.cn>
> 
> NTFS has no subsystem-specific trace events to connect file requests to
> attribute, directory-index and MFT activity. Generic iomap and writeback
> events do not distinguish attributes sharing an MFT record, and
> CONFIG_NTFS_DEBUG printk output is not a structured event interface.
> 
> Add 91 events covering data and metadata paths. Keep the definitions and
> instantiation in fs/ntfs, following XFS's local trace layout. The event
> categories are based on the XFS and ext4 trace headers in this base tree,
> adapted to NTFS's attribute/MFT/index model:
> 
>    - file I/O, folios, readahead, mmap faults, direct-write completion,
>      fsync, iomap results and writeback;
>    - allocation/freeing, delayed-allocation reservations, fallocate,
>      file size changes, cluster mapping and mapping-pair updates;
>    - inode lookup/eviction/writeback, MFT allocation/freeing and I/O;
>    - namespace requests, directory iteration, index lookup/update and
>      index block I/O, splits and root reparenting;
>    - attribute lookup/resizing/residency, named streams, EAs and LZNT1;
>    - volume synchronization/flags, shutdown, errors and LogFile handling.
> 
> File and attribute events identify streams by device, MFT record number,
> attribute type and raw UTF-16LE name. Reservation events include stream
> identity where available and mark allocator releases without inode
> context. MFT record events support extent inodes without VFS inode access.
> Error paths avoid reading uninitialized mapping outputs or released
> runlists, bios and folios. The documentation distinguishes requests,
> results and asynchronous completion. No file data, EA values or index
> keys are recorded. Event fields and output formats are not guaranteed
> to remain compatible across kernel versions. Tools and scripts that
> depend on them may need updating.
> 
> Apply the patches in order on ntfs-next at base commit
> 0d9dc4ba9089357938a32e2585a749d36a18b264. Patch 1 introduces the local
> infrastructure with its first users; subsequent patches add event
> families and call sites together. Patch 7 reuses the writepages class
> introduced by patch 2. The final patch documents field interpretation
> and collection. The 18 small patches retain separate functional areas
> for review.
> 
> Validation on x86_64 with GCC 13:
> 
>    - All 17 code-patch trees passed W=1 builds, both as a tracing-enabled
>      module object and built-in NTFS with tracing disabled (34 builds).
>    - A freshly built kernel with built-in NTFS, tracing, WOF support and
>      lockdep boots under QEMU TCG. Also built with WOF disabled and POSIX
>      ACL support enabled.
>    - The workload covers resident/buffered/direct/mmap I/O, writeback/fsync,
>      sparse files, allocation/hole punch/collapse/insert/truncate, namespace
>      operations and index growth/shrink, streams, EAs, LZNT1 compressed,
>      zero and incompressible blocks, cache eviction, syncfs, ENOSPC,
>      shutdown/fsync-EIO and invalid-volume error reporting.
>    - All 91 retained events appear with no trace overruns/drops, unmatched
>      observed enter/exit counts, kernel warnings or lockdep reports.
>      Data comparisons and expected error checks pass. A field-value check
>      verifies compression stored sizes of 4096, 0 and 65536 bytes for the
>      workload's compressible, all-zero and incompressible 64 KiB blocks.
>    - checkpatch code checks and clean-base sequential patch application
>      pass. The existing F: fs/ntfs/ MAINTAINERS entry covers the new files.
> 
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
> 
> Baolin Liu (1):
>    ntfs: add local trace events for file I/O and fsync
> 
> Dandan Wu (17):
>    ntfs: trace iomap mappings and writeback
>    ntfs: trace cluster allocation and freeing
>    ntfs: trace folio reads, readahead and direct I/O completion
>    ntfs: trace file size changes and fallocate operations
>    ntfs: trace inode lookup, eviction and metadata writeback
>    ntfs: trace MFT record allocation and I/O
>    ntfs: trace directory and namespace operations
>    ntfs: trace attribute lookup, resizing and residency changes
>    ntfs: trace cluster mapping and mapping-pair updates
>    ntfs: trace delayed allocation reservation accounting
>    ntfs: trace index lookup, updates and block splits
>    ntfs: trace LZNT1 compressed reads and writes
>    ntfs: trace volume synchronization, shutdown and errors
>    ntfs: trace LogFile checking and emptying
>    ntfs: trace named stream operations and validation
>    ntfs: trace extended attribute get and set results
>    ntfs: document trace event coverage and interpretation
> 
>   Documentation/filesystems/ntfs.rst |   50 +
>   fs/ntfs/Makefile                   |    5 +-
>   fs/ntfs/aops.c                     |   21 +-
>   fs/ntfs/attrib.c                   |   97 +-
>   fs/ntfs/compress.c                 |   50 +-
>   fs/ntfs/debug.c                    |    2 +
>   fs/ntfs/dir.c                      |    2 +
>   fs/ntfs/ea.c                       |   60 +-
>   fs/ntfs/file.c                     |   70 +-
>   fs/ntfs/index.c                    |   53 +-
>   fs/ntfs/inode.c                    |   42 +-
>   fs/ntfs/iomap.c                    |   55 +-
>   fs/ntfs/lcnalloc.c                 |   45 +-
>   fs/ntfs/logfile.c                  |   31 +-
>   fs/ntfs/mft.c                      |   74 +-
>   fs/ntfs/named_stream.c             |   34 +-
>   fs/ntfs/namei.c                    |   11 +
>   fs/ntfs/ntfs_trace.c               |    9 +
>   fs/ntfs/ntfs_trace.h               | 1644 ++++++++++++++++++++++++++++
>   fs/ntfs/super.c                    |   40 +-
>   20 files changed, 2220 insertions(+), 175 deletions(-)
>   create mode 100644 fs/ntfs/ntfs_trace.c
>   create mode 100644 fs/ntfs/ntfs_trace.h
> 
> 
> base-commit: 0d9dc4ba9089357938a32e2585a749d36a18b264

Hi Namjae and Hyunchul,
    Dandan is my colleague. She shared this series with me before
submitting it. I've reviewed the series, and it looks good to me.
    It would be great to hear your thoughts on Dandan's series.

Thanks,
Baolin

