Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865716;
	b=tJXh6U2wVx+dghJxbCA40U9SAW82EpqZfAUmXn10lft3/w65phEbOY+ogx1TnIhSm53Y
	 eKw1UGzBTa6i0XzpImHdjHETjEZ5kgUv5d9YF3nI1o/FpmzCIs7Rqd4MDRTEQOgeI7jlD
	 vf8jLIKRZUm5OBB2xh8U4HvtWdvWA6PbgksmhGaWjt8dI9gKClODHAGNOCAG95IqnggrQ
	 oW71JXE1AngtyNza4aqBwKu3j3xjrqhqTrcktoOQ/WcYf1RHcdaVSx5BxBMqRjYQsiUUW
	 fxUxnfQJW8nABbcufh/bA/mR6bnAq/g9EVWNtZvxUpdU/uugCTS8oE8FCjSP12YjxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865716;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QKFL+Mpun4Wa4OMKr30/fOErI+9sryEJApzv0m1hwlE=;
	b=241mpA1bJTCVd1xyLYxKx2PnaSsFOw4Bdf3JFqbEgGoelc2qGTP4TVm9DdCy7B3krjjx
	 KNRRXqMBa5Jds13AeHKAsDC2wOoDz5FEvnx1ZxXwjYUxgAmWfe8CB4aG+fzCjBRUXQPJ3
	 PSAZRsOeCKjIu4UVQjvoXHR7n2haXHCl/2rjTxnwRC+CuElWaZGt9P6p1ehQwCTORs4ax
	 5PPh6nCAbbgt7BfMGslxjbR83MAOevJ6S7VFKGslFUzMe7kSEPuARaFwf21zUyNWInxVj
	 4eS3bTmnETiI0jd24RmVOBGUhqq3VRmQxqxCsEsAbvkHnOcvgJP04fkFx1M6NFS4Q/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L6g6D74P;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B70606A31A
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 01:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L6g6D74P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=QKFL+Mpun4Wa4OMKr30/fOErI+9sryEJApzv0m1hwlE=;
	b=L6g6D74Ph5ysEwm+0ioEru5vWmvXc3d0svDAH1jo18I5GrsPtdYKTlQUpE8Xyx
	D4GFvq1ElWopZaTMTogxuECeLD8Njyh/3UymrhBBhu/RBUy7U/Emf4Bis85umKPK
	MvzvcIZANtIlXp7ipTJwnf0b6P4IXHStPWmmjzfG+PQiE=
Message-ID: <73c6143e-4271-4f9b-8608-7271e6e02626@163.com>
Date: Thu, 10 Dec 2026 09:21:39 +0800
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
To: liubaolin <liubaolin12138@163.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, Dandan Wu <wudandan@kylinos.cn>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <a88f1859-5deb-402a-ac7b-f32ff1f4a0f5@163.com>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <a88f1859-5deb-402a-ac7b-f32ff1f4a0f5@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgDHtY+j_hlrnAjTKw--.13777S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrWUtFWfuryUCw4xKr47XFb_yoW7Gr1kpr
	Z2kF95Kw1rAr4xtrs2vw48XFy09an3G3y7tr1YqryfArn8AF1ftFWakw109rykCry3t34v
	qF4jqw47Wry5ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUFjg7UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6gQKoWsZ-qSPlgAA30



在 2026/12/9 11:12, liubaolin 写道:
> 
> 
> 在 2026/12/9 10:35, Dandan Wu 写道:
>> From: Dandan Wu <wudandan@kylinos.cn>
>>
>> This series adds 76 local NTFS trace events to connect fsync and file
>> changes to cluster allocation, attributes, directory indices and MFT
>> activity. It also covers named streams, EAs, LZNT1 compression, volume
>> state and LogFile handling. Definitions and instantiation stay in
>> fs/ntfs, following XFS's local trace layout.
>>
>> Ordinary buffered/direct I/O, iomap results and writeback progress use
>> the existing iomap and writeback events. Retained NTFS events provide
>> attribute/stream identity and filesystem-specific requests and results.
>> Namespace request events link device, parent MFT number and name to
>> attribute and index activity. They also cover attempts that fail inside
>> NTFS, before a successful-operation notification could be emitted.
>>
>> Attribute and stream names are recorded as UTF-16LE bytes; dentry and EA
>> names are strings. File data, EA values and index keys are not recorded.
>> Event names and fields may change between kernel versions, so tracing
>> tools should check the running kernel's formats.
>>
>> The series contains 15 code patches followed by a documentation patch,
>> based on ntfs-next at 0d9dc4ba9089357938a32e2585a749d36a18b264. Each code
>> patch adds its event definitions and call sites together.
>>
>> Changes since v1:
>>
>>    - Drop 15 events for ordinary read/write requests, iomap mappings,
>>      folio reads, readahead, mmap faults, direct-write completion and
>>      writepages. Remove the two patches dedicated to those paths.
>>    - Separate entry and exit layouts throughout the series. Entries
>>      carry request parameters; exits carry identity and results.
>>      Remove constant placeholder fields and repeated request parameters.
>>    - Place 64-bit fields before smaller fields across all event layouts,
>>      including dynamic-data locators, to avoid internal padding.
>>    - Move output dereferences, conditional values and conversions into
>>      the events. Guard mapping/allocation outputs on errors, while
>>      preserving values that must be saved before cleanup or mutation.
>>    - Trace stream creation through NTFS_IOC_STREAM_WRITE as well as
>>      pathname creation, immediately before attempting to add an absent
>>      attribute. Writes to existing streams do not emit creation events.
>>    - Update the documentation and commit descriptions for the reduced
>>      event set and revised field semantics.
>>    - Cover the MFT free error path and omit cached MFT mapping events.
>>      Clarify inode identifiers, event naming and name-filter limitations.
>>
>> Baolin Liu (1):
>>    ntfs: add local trace events for fsync
>>
>> Dandan Wu (15):
>>    ntfs: trace cluster allocation and freeing
>>    ntfs: trace file size changes and fallocate operations
>>    ntfs: trace inode lookup, eviction and metadata writeback
>>    ntfs: trace MFT record allocation and I/O
>>    ntfs: trace directory and namespace operations
>>    ntfs: trace attribute lookup, resizing and residency changes
>>    ntfs: trace cluster mapping and mapping-pair updates
>>    ntfs: trace delayed allocation reservation accounting
>>    ntfs: trace index lookup, updates and block splits
>>    ntfs: trace LZNT1 compressed reads and writes
>>    ntfs: trace volume synchronization, shutdown and errors
>>    ntfs: trace LogFile checking and emptying
>>    ntfs: trace named stream operations and validation
>>    ntfs: trace extended attribute get and set results
>>    ntfs: document trace event coverage and interpretation
>>
>>   Documentation/filesystems/ntfs.rst |   60 ++
>>   fs/ntfs/Makefile                   |    5 +-
>>   fs/ntfs/attrib.c                   |   94 +-
>>   fs/ntfs/compress.c                 |   45 +-
>>   fs/ntfs/debug.c                    |    2 +
>>   fs/ntfs/dir.c                      |    2 +
>>   fs/ntfs/ea.c                       |   60 +-
>>   fs/ntfs/file.c                     |   60 +-
>>   fs/ntfs/index.c                    |   53 +-
>>   fs/ntfs/inode.c                    |   46 +-
>>   fs/ntfs/iomap.c                    |    6 +-
>>   fs/ntfs/lcnalloc.c                 |   45 +-
>>   fs/ntfs/logfile.c                  |   31 +-
>>   fs/ntfs/mft.c                      |   59 +-
>>   fs/ntfs/named_stream.c             |   35 +-
>>   fs/ntfs/namei.c                    |   11 +
>>   fs/ntfs/ntfs_trace.c               |    6 +
>>   fs/ntfs/ntfs_trace.h               | 1524 ++++++++++++++++++++++++++++
>>   fs/ntfs/super.c                    |   39 +-
>>   19 files changed, 2027 insertions(+), 156 deletions(-)
>>   create mode 100644 fs/ntfs/ntfs_trace.c
>>   create mode 100644 fs/ntfs/ntfs_trace.h
>>
>>
>> base-commit: 0d9dc4ba9089357938a32e2585a749d36a18b264
> 
> Hi Dandan,
>     I tried applying this to ntfs-next at dfefdcb22d58. git am completed
> without conflicts, but the hunk adding trace_ntfs_attr_expand_enter()
> landed in __ntfs_attr_truncate_vfs() instead of ntfs_attr_expand_locked().
> 
>     This breaks the build because prealloc_size is undeclared and the 
> trace_out label is missing in that function.
>    Could you rebase the series on the updated ntfs-next and check the 
> build again?
> 
> Thanks,
> Baolin.

Hi Baolin,
     Thank you for your review. I will address this issue you found in v3.

Thanks,
Dandan.

