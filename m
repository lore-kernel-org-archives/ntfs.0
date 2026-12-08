Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713269;
	b=jv5bMBzM8cArhtQruzkzTsdxpnxTcy92ayDKHwS511eC5l2zglZqNHQkBQTOQXbHC2nA
	 cgm1/HSSoYsvgKhGJtF/Af701wwjfSkYIxUwGlj18ukUh9sfhlpr1jOkUuG+O47PtjDBE
	 nOe5DfERfyx8yQ6WEkdhTtikw2KA7AURYurlqRJGSy1XikO2nmPz3omfVokxfChL1t9rG
	 WWBmS72g8nu59nqGqOYHk89Keu4TGlBTCoF6QxS1TYfKHojJeApYo7dCzDjzi8H6B2Zfv
	 kbGb7B9LzVoV1tjqdQmbEbAGsMaGMah+1ft00FbiHizS2ED0eHpbgGmXjTuIR+IQO2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713269;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=s5BUnKsOeR4nOtR7guHRmdS9mRFUWWrGZ/SGFBjuWjU=;
	b=H1s8ckf9akRpPU5v17xL+r1+ds3XD32RMxQso6WscUnmyKCtQD5raGzApqWFn1TDjp74
	 7vwnU9XU1TYWbEZKmf/VOAN4KYghwfle2iWOdjhHuMQc6wnylWHMKicK6IBT/DcfG2i6V
	 y+kkjZ238kTukLTgqC5ra/H96HtGx/QgdtVtecfO0v5AMrDDdi+oWxRI2+P2nXupbfdkI
	 WWq6F7zYAh0s6fcdaEmEjG2M9tR0ZfUhrYHqoPZOXs1d61Oj9oVt1i6TjsHU4wYg/WoYA
	 I1wrgzXYfdYr4miuL4csk88QomFswL476gt2m9yxW5XWYxwqrogJ3q+/HxtEpIVesWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gbUmV9HH;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A0F606A330
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 07:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A0F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gbUmV9HH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=s5BUnKsOeR4nOtR7guHRmdS9mRFUWWrGZ/SGFBjuWjU=;
	b=gbUmV9HHQ0f7rB79BaAzTbgha7DoEGsd1nAqUUfQL6uEPzCDkVrL6KAe6EJM+a
	oeFe5bWkRFEgSdkNtQFF/Kkqgv2TlttbJBodUs0MOcONUURZtv+mClwLzELptLHL
	v9G1CVgQ2qGv27cSa9ceOyALRkHlBrARCxtr7sEGZ+BHo=
Message-ID: <5dbffefa-b08b-429e-b3a3-746146dcf72f@163.com>
Date: Tue, 8 Dec 2026 15:00:36 +0800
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
Subject: Re: [PATCH v7 00/31] Report NTFS metadata errors and shutdown through
 FAN_FS_ERROR
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
 <axeT7QtrmO6RnY5D@hyunchul-PC02>
From: Xuewen Wang <wangxuewen_ky@163.com>
In-Reply-To: <axeT7QtrmO6RnY5D@hyunchul-PC02>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3X7sUqxdr1RC6Mw--.35424S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Cw13uF1rAryxZr48AF4Utwb_yoWkCry8pF
	93G395t397tryIvrsrt3y2ya4F93Z3Ga1Utw15Gw17urn8KF1FqFWFg3Wv9FZ5uryFq3yq
	qw4jq39rCryUAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUructUUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbCzRaQeWsXqxb0vwAA34



在 2026/12/8 13:21, Hyunchul Lee 写道:
> Hi Xuenwen,
> 
> On Fri, Dec 04, 2026 at 03:48:53PM +0800, Xuewen Wang wrote:
>> From: Xuewen Wang <wangxuewen@kylinos.cn>
>>
>> Report NTFS metadata corruption, failed recovery and shutdown through
>> FAN_FS_ERROR. File events identify the affected base file; volume events
>> cover errors without a safe file reference. Preserve the volume error bit
>> and errors= policy. Before SB_ACTIVE, metadata reporting helpers record
>> the volume error state without queuing an event.
>>
>> Use -EFSCORRUPTED (-EUCLEAN) for confirmed corruption in the updated error
>> paths, both in reports and in failing NTFS operations. Preserve genuine
>> I/O, allocation and unsupported-format errors. Ordinary EOF and missing
>> names or streams are not corruption. Partial-I/O and best-effort
>> operations retain their return semantics; independent recovery failures
>> can report a different errno from the initiating operation.
>>
>> Based on ntfs-next commit 660cb7022966 ("ntfs: map a read past the end
>> of the runlist as a hole").
>>
>> Changes in this refreshed v7:
>> - Rebase onto the updated ntfs-next, preserving the upstream short-write,
>>    LZNT1 input-boundary, directory-size, case-insensitive lookup and
>>    named-stream locking fixes.
>> - Adapt both extended-system-file checks to carry lower-level report
>>    ownership. Preserve the upstream protection of $Extend metadata.
>> - Report non-root directory self-references from locked named-stream
>>    lookups as EUCLEAN. Keep the root self-entry and unlocked revalidation
>>    from generating corruption reports.
>> - Cover missing required metadata in the new data-size setter. Move
>>    failed size-restoration reports to the short-write cleanup exit, and
>>    avoid repeating corruption already reported below. Keep notifications
>>    for other recovery failures, including ENOMEM and ENOSPC.
>> - Drop six patches already merged into ntfs-next: mapping-pairs writeback
>>    error propagation, cluster-free count handling, source-record removal
>>    failure handling, search-context error propagation, buffered fallback
>>    writeback errors, and export-parent locking. The series now contains
>>    31 patches. Keep the maintainer's versions of these changes.
>> - Adapt EA creation-cleanup reporting to the upstream tri-state lookup
>>    code, preserving its errno diagnostics and deferring our reports until
>>    after cleanup and unlocking. Reconcile the EA lookup comment.
>> - Preserve upstream's system-record-only MFT mirror comparison, index
>>    buffer kvfree(), and FILE_NAME flexible-array allocation changes.
>> - Retain the v6 review fix for obsolete EINTR/ERESTARTSYS handling after
>>    upstream commit 136760737a76 ("ntfs: don't let a fatal signal interrupt
>>    metadata reads"). Keep valid signal handling for named-stream payload
>>    I/O, preallocation and other interruptible data paths.
>> - Retain single-report handling for inode/attribute/index loading,
>>    external extent lookup, attribute-list reads, EA and reparse decoding.
>>    Missing required metadata and locally detected corruption still report.
>> - Avoid reporting STANDARD_INFORMATION lookup failures again from inode
>>    writeback. Keep the local report for a missing required attribute,
>>    preserve fsync errno and ENOMEM redirty behavior, and introduce the
>>    ownership tracking in patch 17 before extending it in patch 26.
>> - Leave missing MFT runlist reports to the block mapper. Base-record
>>    and extent-record writeback propagate its error without repeating
>>    the volume report at the inode writeback exit.
>> - Avoid repeating mapping-pairs corruption at the inode writeback exit.
>>    Keep the original errno, dirty-runlist state and ENOMEM retry behavior.
>> - Propagate already-reported corruption through attribute-list updates and
>>    avoid reporting it again after attribute writes. Preserve notifications
>>    for unreported failures after metadata changes and independent recovery
>>    failures. Fold these corrections into patches 13 and 14.
>> - Retain the MFT writeback correction: report a failed synchronous write
>>    in the lower writeback path, without repeating it at the inode writeback
>>    exit. Preserve fsync errno and ENOMEM redirty behavior.
>>
>> Earlier review changes retained:
>> - The standalone Fixes-tagged fixes and search-context changes are now
>>    upstream; they do not depend on this series' new reporting helpers.
>>    Keep reporting integration for the attribute-move fix in the last patch.
>> - Cover the directory lookup, index-block read and nonresident iomap
>>    corruption paths identified in v3. Use ntfs_inode_base() for base-file
>>    attribution and test_and_set_bit() for each shutdown transition.
>> - ntfs_attr_exist() preserves lookup failures instead of reporting them
>>    as absence. Preserve the inner ntfs_read_inode_mount() errno instead
>>    of returning -1. Keep local reports at the affected cleanup exits.
>> - Distinguish malformed or missing required EA metadata from lower-level
>>    read failures, and recheck HasEA under mrec_lock in listxattr().
>> - Preserve ntfs_icx_ia_ensure() errors, clear failed allocation pointers
>>    before cleanup, and report missing required INDEX_ALLOCATION metadata.
>>    Treat invalid child VCNs as corruption in lookup and readdir.
>>
>> Series organization:
>> - 1-3: remaining read/compression/readdir error propagation.
>> - 4: file and volume metadata reporting helpers.
>> - 5-10: boot/system metadata, logfile, runlists, iomap and compression.
>> - 11-17: attribute metadata, failed updates and inode cleanup.
>> - 18-23: index/directory operations, namespace recovery and exportfs.
>> - 24-29: MFT, EA/ACL, named-stream and reparse/ObjectID reporting.
>> - 30: atomic shutdown reporting.
>> - 31: reporting integration for the upstream attribute-move fix.
>>
>> Validation on the refreshed base:
>> - Built NTFS with W=1 at all 31 intermediate stages and checked all 31
>>    NTFS translation units with Sparse C=2, without NTFS diagnostics.
>> - Passed 18 QEMU runtime cases covering normal file/namespace/stream
>>    operations, corruption reports, readdir, shutdown, ustat selftests,
>>    fsync/remount/data verification, O_TMPFILE, ACL inheritance and large EAs.
>> - Passed 24 focused QEMU cases checking exact event counts for malformed
>>    or missing inode, attribute, index, extent, EA and reparse metadata.
>>    Required-metadata corruption reports once; absent streams and healthy
>>    operations remain silent. These include directory self-reference checks
>>    and a healthy short write with preallocated space.
>> - Injected missing attributes during initialized-size and data-size
>>    restoration each report EUCLEAN once. EIO, ENOMEM and ENOSPC recovery
>>    failures each report once; the write retains its positive short count.
>> - A single injected synchronous MFT BIO failure returns EIO from fsync
>>    and reports one error. The healthy control succeeds without an event.
>> - A single malformed STANDARD_INFORMATION value returns EUCLEAN from
>>    fsync and reports one error. Missing required metadata still reports
>>    once, and the healthy control succeeds without an event.
>> - A one-shot failure of MFT block mapping returns EUCLEAN from fsync
>>    with one error count; the healthy control succeeds without an event.
>> - A one-shot malformed nonresident DATA attribute during mapping-pairs
>>    writeback returns EUCLEAN from fsync and reports once. Missing required
>>    DATA metadata still reports once; healthy buffered writes remain silent.
>> - Runtime configurations enable non-strict KCSAN and lockdep. No KCSAN
>>    or lockdep diagnostics were detected in the checked runtime logs.
>>
>> The v7 patches are available at:
>> https://github.com/liubaolin-murphy/liubaolin-ntfs/tree/main/ntfs_notify/ntfs_notify_patch_v7
>>
>> Thanks to Hyunchul and Namjae for reviewing the earlier versions.
>>
>> Baolin Liu (8):
>>    ntfs: add filesystem metadata error reporting helpers
>>    ntfs: report runlist and cluster allocation metadata errors
>>    ntfs: report attribute lookup and validation errors
>>    ntfs: report attribute list update and recovery failures
>>    ntfs: report MFT record validation and lifecycle errors
>>    ntfs: report MFT bitmap and data growth recovery failures
>>    ntfs: report MFT writeback errors to fsnotify
>>    ntfs: report each shutdown transition once
>>
>> Dandan Wu (9):
>>    ntfs: report required system file and volume metadata errors
>>    ntfs: report logfile metadata and emptying errors
>>    ntfs: report LZNT1 and WOF compressed stream errors
>>    ntfs: report attribute resize and relocation recovery failures
>>    ntfs: report incomplete attribute range updates
>>    ntfs: report index validation and block I/O errors
>>    ntfs: preserve and report index traversal errors
>>    ntfs: report directory lookup and metadata corruption
>>    ntfs: report index update and recovery failures
>>
>> Xuewen Wang (14):
>>    ntfs: preserve synchronous buffered read errors
>>    ntfs: preserve compressed I/O preparation errors
>>    ntfs: retain directory iteration state after errors
>>    ntfs: report boot geometry and MFT bootstrap errors
>>    ntfs: report iomap metadata corruption
>>    ntfs: report attribute record update and cleanup failures
>>    ntfs: report attribute conversion and mapping update failures
>>    ntfs: report inode metadata and eviction cleanup errors
>>    ntfs: report namespace and file recovery errors
>>    ntfs: report export parent reconstruction errors
>>    ntfs: report EA metadata and restoration errors
>>    ntfs: report named stream metadata and recovery errors
>>    ntfs: report reparse and object ID metadata errors
>>    ntfs: report attribute move removal and cleanup failures
>>
>>   fs/ntfs/aops.c         |  20 +-
>>   fs/ntfs/attrib.c       | 754 +++++++++++++++++++++++++++++++----------
>>   fs/ntfs/attrib.h       |   4 +-
>>   fs/ntfs/attrlist.c     |  79 +++--
>>   fs/ntfs/attrlist.h     |   4 +-
>>   fs/ntfs/bitmap.c       |   2 +-
>>   fs/ntfs/compress.c     |  35 +-
>>   fs/ntfs/dir.c          |  97 ++++--
>>   fs/ntfs/ea.c           | 163 +++++----
>>   fs/ntfs/file.c         |  25 +-
>>   fs/ntfs/index.c        | 356 ++++++++++++-------
>>   fs/ntfs/inode.c        | 302 ++++++++++++-----
>>   fs/ntfs/inode.h        |  10 +-
>>   fs/ntfs/iomap.c        |  56 ++-
>>   fs/ntfs/lcnalloc.c     |  17 +-
>>   fs/ntfs/logfile.c      |  58 ++--
>>   fs/ntfs/mft.c          | 333 +++++++++++-------
>>   fs/ntfs/named_stream.c |  58 +++-
>>   fs/ntfs/namei.c        | 165 ++++++---
>>   fs/ntfs/object_id.c    |  50 ++-
>>   fs/ntfs/reparse.c      | 114 +++++--
>>   fs/ntfs/reparse.h      |   2 +-
>>   fs/ntfs/runlist.c      |  23 +-
>>   fs/ntfs/runlist.h      |   4 +-
>>   fs/ntfs/stream.h       |   2 +-
>>   fs/ntfs/super.c        | 296 +++++++++++-----
>>   fs/ntfs/volume.h       |   4 +
>>   fs/ntfs/wof.c          |  39 ++-
>>   28 files changed, 2219 insertions(+), 853 deletions(-)
>>
>>
>> base-commit: 660cb70229665c241b4ea5537491d7cd01c25ad8
>> -- 
>> 2.51.0
>>
> 
> Logging and reporting appears to be handled by separated calls, even
> though many sites call both one after the other.
> 
>    ntfs_error(...);
>    ...
>    ntfs_report_file_metadata_error(...);
> 
> How about combining the two calls into a single helper that handles
> the ratelimited logging, the fserror report, NVolSetErrors, and the
> errors policy in one place?
> 
Hi Hyunchul,

Thank you for your suggestion. I will check it and address it in v8 if 
changes are needed.

Regards,
Xuewen

