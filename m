Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785952;
	b=OWi/yN8bYbkWxzbpn+hR6ZNt0+LLEkEv7pZxm8ieHwMY+h1y7mnutfr6Kms42L0IDOxI
	 RNQgJse5U87XbB6rwZO46nRMeZF4Qxj/8+le6JVZ5RNnic41JbQhxhnb1BcK0QMhGiEYz
	 Ng5btBphsnZpfh/R5fEWLycr+pzURv3Z/QuuN7UqKEumP8jW6aC31XZgVBcWu3smsiQab
	 3yfJDfHg3JBM5KTZksLlhWWgPyrnJltbSz4LesGqRLa+hYOcuaubF23jyeqiB6QeWpqM4
	 TKzEHkGuX/l7ASfoJP765lmOennphMhxa+xjLVH0DXWGI/FoiLtOA7GxmHAjBOgpjig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785952;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=zgVE+PWyUnt77HCwEtMGDYqF32T/K3Smtj01q55ff4M=;
	b=DoOnKlRD0bJPfAzVpDYiE3Rra0wtXxLzr/twiKIVhXKqThhq/+6B06dtglGmzhtMVBwL
	 OFYjcvFylGm5okrBKLXNOlefKEjQfz5EdJU/CJlGUlGA/hkj5jcZWNlLwj2XgFHpqaDtS
	 kcgLoTySaGlz6ydsZvBRtB7JduZ9RzqslmIi5G3YTQULgSTayCU0R0/Uz/A7cYLuX1KT5
	 52nkPxKRcUK6HE7IPNBujAk1S+uEfOnmsQHJGlb3gPronPA2keuzor7Mc4CYUGI7ArK6r
	 99+BloipIlMhI22MgWUDVy8AXq4iFUIuPxM7CkV5+GZDhWPf+BETHxSOdfvhfJYErMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TtEaniw6;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90C0606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 03:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TtEaniw6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=zgVE+PWyUnt77HCwEtMGDYqF32T/K3Smtj01q55ff4M=;
	b=TtEaniw6qd6R2rI2YQFEtKrEwFY2KKgeGfQ3tfTuvhVaL9k4+rNU+p31De+dVi
	I9q0bhbal+FtwKtzxO7loFTy9d/POUaP8jwW3HgE6Lixe6pvo96XU7BrTaCoHobj
	WTF2W/X9dcNmr506cOY0G0WF+i7u0xSciO2Faqkaw7x1M=
Received: from [IPV6:2409:8900:1a97:b353:811f:ee8:12a9:71f0] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3l3wOxxhrg_ObNQ--.3141S2;
	Wed, 09 Dec 2026 11:12:15 +0800 (CST)
Message-ID: <a88f1859-5deb-402a-ac7b-f32ff1f4a0f5@163.com>
Date: Wed, 9 Dec 2026 11:12:13 +0800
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
Subject: Re: [PATCH v2 00/16] ntfs: add local trace events for
 filesystem-specific operations
To: Dandan Wu <dand_wu@163.com>, linkinjeon@kernel.org, hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, Dandan Wu <wudandan@kylinos.cn>
References: <20261209023610.1469006-1-dand_wu@163.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261209023610.1469006-1-dand_wu@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3l3wOxxhrg_ObNQ--.3141S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrWUtFW8Gw15tFW5Gr45ZFb_yoWrtw4rpr
	ZFk3s5Kw1FyF4xt3savr4UJF1F93Z3G3y5tw1jq34fArn5GF1ftay3t3W0vr95Aryaq34v
	qF4Uuw47Wry5ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUYYLgUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g-VoGsYxw-SvQAA3E



在 2026/12/9 10:35, Dandan Wu 写道:
> From: Dandan Wu <wudandan@kylinos.cn>
> 
> This series adds 76 local NTFS trace events to connect fsync and file
> changes to cluster allocation, attributes, directory indices and MFT
> activity. It also covers named streams, EAs, LZNT1 compression, volume
> state and LogFile handling. Definitions and instantiation stay in
> fs/ntfs, following XFS's local trace layout.
> 
> Ordinary buffered/direct I/O, iomap results and writeback progress use
> the existing iomap and writeback events. Retained NTFS events provide
> attribute/stream identity and filesystem-specific requests and results.
> Namespace request events link device, parent MFT number and name to
> attribute and index activity. They also cover attempts that fail inside
> NTFS, before a successful-operation notification could be emitted.
> 
> Attribute and stream names are recorded as UTF-16LE bytes; dentry and EA
> names are strings. File data, EA values and index keys are not recorded.
> Event names and fields may change between kernel versions, so tracing
> tools should check the running kernel's formats.
> 
> The series contains 15 code patches followed by a documentation patch,
> based on ntfs-next at 0d9dc4ba9089357938a32e2585a749d36a18b264. Each code
> patch adds its event definitions and call sites together.
> 
> Changes since v1:
> 
>    - Drop 15 events for ordinary read/write requests, iomap mappings,
>      folio reads, readahead, mmap faults, direct-write completion and
>      writepages. Remove the two patches dedicated to those paths.
>    - Separate entry and exit layouts throughout the series. Entries
>      carry request parameters; exits carry identity and results.
>      Remove constant placeholder fields and repeated request parameters.
>    - Place 64-bit fields before smaller fields across all event layouts,
>      including dynamic-data locators, to avoid internal padding.
>    - Move output dereferences, conditional values and conversions into
>      the events. Guard mapping/allocation outputs on errors, while
>      preserving values that must be saved before cleanup or mutation.
>    - Trace stream creation through NTFS_IOC_STREAM_WRITE as well as
>      pathname creation, immediately before attempting to add an absent
>      attribute. Writes to existing streams do not emit creation events.
>    - Update the documentation and commit descriptions for the reduced
>      event set and revised field semantics.
>    - Cover the MFT free error path and omit cached MFT mapping events.
>      Clarify inode identifiers, event naming and name-filter limitations.
> 
> Baolin Liu (1):
>    ntfs: add local trace events for fsync
> 
> Dandan Wu (15):
>    ntfs: trace cluster allocation and freeing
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
>   Documentation/filesystems/ntfs.rst |   60 ++
>   fs/ntfs/Makefile                   |    5 +-
>   fs/ntfs/attrib.c                   |   94 +-
>   fs/ntfs/compress.c                 |   45 +-
>   fs/ntfs/debug.c                    |    2 +
>   fs/ntfs/dir.c                      |    2 +
>   fs/ntfs/ea.c                       |   60 +-
>   fs/ntfs/file.c                     |   60 +-
>   fs/ntfs/index.c                    |   53 +-
>   fs/ntfs/inode.c                    |   46 +-
>   fs/ntfs/iomap.c                    |    6 +-
>   fs/ntfs/lcnalloc.c                 |   45 +-
>   fs/ntfs/logfile.c                  |   31 +-
>   fs/ntfs/mft.c                      |   59 +-
>   fs/ntfs/named_stream.c             |   35 +-
>   fs/ntfs/namei.c                    |   11 +
>   fs/ntfs/ntfs_trace.c               |    6 +
>   fs/ntfs/ntfs_trace.h               | 1524 ++++++++++++++++++++++++++++
>   fs/ntfs/super.c                    |   39 +-
>   19 files changed, 2027 insertions(+), 156 deletions(-)
>   create mode 100644 fs/ntfs/ntfs_trace.c
>   create mode 100644 fs/ntfs/ntfs_trace.h
> 
> 
> base-commit: 0d9dc4ba9089357938a32e2585a749d36a18b264

Hi Dandan,
    I tried applying this to ntfs-next at dfefdcb22d58. git am completed
without conflicts, but the hunk adding trace_ntfs_attr_expand_enter()
landed in __ntfs_attr_truncate_vfs() instead of ntfs_attr_expand_locked().

    This breaks the build because prealloc_size is undeclared and the 
trace_out label is missing in that function.
   Could you rebase the series on the updated ntfs-next and check the 
build again?

Thanks,
Baolin.

