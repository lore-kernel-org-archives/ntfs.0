Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591768;
	b=OGJnNnoivxqqGIldAYjU1FK5lK11VBpy+XthZ23Taf14JtEqJ73lmmH7uBTtrd4FONXc
	 owr4OV7Ye8xQBPQQig4HzDWPOi1uQEdgGJU9mRV81otwUkv58PyhilBi8216bKvAwOffF
	 06TNBf8O86Sjvd907tdAMswfieFro7G8oT3WLjeZkf6c4bWsT/1qBQ0MIW2WuuA2iWYwg
	 FfsvMCiNRqUtwsR0Bjdjatu74MWhAZkQ1jlAYP4nRzVAuS3meumjJRdxJ0PEclGpUs8t7
	 anwXP+EH4LgSmGFb+pEnVp83Irp4VHrdH6XKsd7v54pFp82jKeXQzZ8WiKLzdj10F8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591768;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ZjDB0cBeQuIXcsRpNjCQ7DzKLVhjxO6V1MxEg2Jd1Ak=;
	b=Rco8POPRGp6nEm+v8gGkbD3gXNxADPZTVpynbC0pLwjsR2x+DFr/Bvrc9r+LnZUtSnCk
	 g3z8qk66ZYFaJVMzZyWC6LZ7gdrFy64cr5Ny1BZFmzybblyFYvQA2Jz/PL6yIV4+epfGC
	 CUUgvZbHzBXYs6xvaY2AyXqH3dQ75BPjnKNy+aT32bpE3R1djj76qWnhh3bbdXmN4rcj7
	 kLEJ9tupcuVo3QsKwFsuU7jx7Jm/bvnPnu9Y8VaV3GBWszyYcmR4rFNs7ko3Q6Ayeiqpw
	 AoqGm1M5gIzUSip24h9fAkx35yMorXSxrdGm99jGcQbETlqm82z7khg3cQR/GXFVZaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=haOXXwkF;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD39606A337
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 11:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD39606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=haOXXwkF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=ZjDB0cBeQuIXcsRpNjCQ7DzKLVhjxO6V1MxEg2Jd1Ak=;
	b=haOXXwkF3RrOknXdC3MgJBcBzHbzne4faAqwMlTIqRLJP405d+7hmNIsV0WDlx
	DgW1nj83l758B2kKDddZygqhHokEFpkajJFG5Wjeb9ZIgAs+WR4WBDKg5AdOb61I
	/B43S0n2kFBLoHGeLtCQiWUtVpla9xhUtOmAzDRN/nLSI=
Received: from [IPV6:2409:8951:5e1a:701:3fcf:3aae:9640:4cbe] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCHZBDCEiVrup5pPg--.63228S2;
	Fri, 18 Dec 2026 19:02:28 +0800 (CST)
Message-ID: <d9802a08-fd8e-47ad-9e42-b73f5a3fb4e2@163.com>
Date: Fri, 18 Dec 2026 19:02:26 +0800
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
Subject: Re: [PATCH v2] ntfs: fix bio sector and length for unaligned
 synchronous attribute writes
To: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
 ntfs@lists.linux.dev
References: <20261217113513.568-1-holyting07@gmail.com>
 <20261217145211.213495-1-holyting07@gmail.com>
 <07521e4c-f627-4f9a-8b94-b0d5f89ad776@163.com>
 <CAMB6_ZgSiP6gvheyF3f17QMx3whNhSqmmWCCY1-H+xAm=frk=Q@mail.gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <CAMB6_ZgSiP6gvheyF3f17QMx3whNhSqmmWCCY1-H+xAm=frk=Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wCHZBDCEiVrup5pPg--.63228S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WrW7uFykCFyxXF13uw47XFb_yoWxtrW3pF
	Z7KFnIyr4DJr9rCwsaqF4qqFySyrWfKF4UXa97Gw1xC3Z0gwn7KFWUKryUua4kGrZ3Gr10
	q3WYk3y3uFn8ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UjYLPUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gTZpGslEsRF9QAA37



在 2026/12/18 14:36, 이경재 写道:
> Hi Baolin,
> 
> Thanks for the review. Agreed, ntfs_pidx_to_cluster() has no users left
> after this patch.
> 
> I'd rather drop it in a separate patch, though. This fix is tagged for
> stable, and on 7.1.y and 7.2.y the helper is still used in fs/ntfs/mft.c,
> so removing it here would break the backport there.
> 
> I'll send a follow-up patch on top of this one that removes it, without
> a stable tag. If Namjae prefers it folded into a v3 instead, I can do
> that.
> 
> Thanks,
> Kyungjae

Hi Kyungjae,
    Thanks for your confirmation. I agree with you.

Thanks,
Baolin

> 
> 2026년 12월 18일 (금) 오후 1:51, liubaolin <liubaolin12138@163.com>님이 작성:
>>
>>
>>
>> 在 2026/12/17 22:52, Kyungjae Lee 写道:
>>> ntfs_inode_attr_pwrite() can write an attribute range synchronously.
>>> ntfs_ib_write() uses this for directory index (INDX) blocks when
>>> icx->sync_write is set, which ntfs_icx_ib_sync_write() does when
>>> ntfs_inode_sync_filename() updates the parent directory entry during
>>> inode writeback.  ntfs_inode_attr_pwrite() also forces a synchronous
>>> write for attribute inodes whose base inode has no link left.
>>>
>>> The synchronous path builds the bio from the start of the folio and
>>> ignores the offset of the data inside it:
>>>
>>>    - the VCN is taken from folio->index, and lcn_folio_off is only set
>>>      when the cluster is larger than a page, so the bio is aimed at the
>>>      cluster holding the start of the folio instead of the one holding
>>>      the data;
>>>    - the bio length is min(run bytes, folio_size(folio)) while the data
>>>      starts at 'offset', so bio_add_folio(bio, folio, length, offset) can
>>>      cover up to 'offset' bytes past the end of the folio.
>>>
>>> An index block that does not start at a folio boundary (index records
>>> smaller than the folio, e.g. 2048-byte records with 4K pages, or the
>>> default 4096-byte records with 16K pages) is therefore written to the
>>> wrong place on disk, which corrupts the directory index. When the run
>>> extends past the folio, the write also reads memory beyond the folio
>>> and stores it on disk:
>>>
>>>     BUG: KASAN: use-after-free in copy_folio_from_iter_atomic+0xa10/0x1920
>>>     Read of size 2048 at addr ffff8880192b8000 by task kworker/u8:0/13
>>>
>>> Write the sectors that hold the copied range instead: round the start
>>> of the range down and its end up to the volume sector size, derive the
>>> VCN and the offset inside the cluster from the byte position of that
>>> start, count the clusters from it, limit each bio to the rest of the
>>> run and of the range, and start following runs at offset 0 of their
>>> first cluster.  The volume sector size is a multiple of the logical
>>> block size, so bi_sector and bi_size stay aligned also for writes that
>>> do not start on a sector boundary, such as the 1-byte $BITMAP updates.
>>> The rest of those sectors is uptodate in the folio, which is either
>>> filled completely or read before the copy.
>>>
>>> The problem was found by code review with an AI assistant and confirmed
>>> under QEMU on x86_64 with KASAN and on arm64 with 16K pages.
>>>
>>> Fixes: af0db57d4293 ("ntfs: update inode operations")
>>> Cc: stable@vger.kernel.org
>>> Assisted-by: Claude:claude-opus-4-8
>>> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
>>> ---
>>> v2:
>>>    - Round the written range to the volume sector size, so that bi_sector
>>>      and bi_size stay aligned to the logical block size when the range
>>>      does not start or end on a sector boundary (Sashiko review of v1).
>>>    - Write only the sectors holding the range instead of the rest of the
>>>      folio.
>>> v1: https://lore.kernel.org/all/20261217113513.568-1-holyting07@gmail.com/
>>>
>>> Tested on ntfs-next 5d353714fb45 with KASAN:
>>>    - x86_64, 2048-byte index records: without the patch the directory
>>>      index is corrupted after an append and sync; with it all index
>>>      blocks stay in place.
>>>    - x86_64, loop devices with 512-byte and 4096-byte logical blocks
>>>      (mkntfs -s 512 / -s 4096, 4K and 64K clusters): create, append,
>>>      rename and unlink in a directory with sync, and an O_TMPFILE file
>>>      with large xattrs linked afterwards. Everything matches after a
>>>      remount and with ntfsls/ntfscat, and every bio built by the
>>>      synchronous path is aligned to the logical block size.
>>>    - arm64 with 16K pages, 4K and 64K clusters: the directory index is
>>>      no longer corrupted.
>>> Builds without warnings with W=1. A reproducer has been sent privately
>>> to the maintainers.
>>>
>>>    fs/ntfs/inode.c | 28 ++++++++++++++++++----------
>>>    1 file changed, 18 insertions(+), 10 deletions(-)
>>>
>>> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
>>> index 9ce6d028ebe0..e2618ef8426a 100644
>>> --- a/fs/ntfs/inode.c
>>> +++ b/fs/ntfs/inode.c
>>> @@ -4022,17 +4022,28 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
>>>                if (sync) {
>>>                        struct ntfs_volume *vol = ni->vol;
>>>                        s64 lcn, lcn_count;
>>> -                     unsigned int lcn_folio_off = 0;
>>> +                     unsigned long end;
>>> +                     unsigned int lcn_folio_off;
>>>                        struct bio *bio;
>>>                        u64 rl_length = 0;
>>>                        s64 vcn;
>>>                        struct runlist_element *rl;
>>>                        int bio_err;
>>>
>>> +                     /*
>>> +                      * The bio must be aligned to the logical block size.
>>> +                      * Write the whole sectors holding the copied range; the
>>> +                      * rest of them is uptodate in the folio.
>>> +                      */
>>> +                     end = round_up(offset + attr_len, vol->sector_size);
>>> +                     offset = round_down(offset, vol->sector_size);
>>> +                     lcn_folio_off = (folio_pos(folio) + offset) &
>>> +                                     vol->cluster_size_mask;
>>>                        lcn_count = max_t(s64, 1,
>>> -                                       ntfs_bytes_to_cluster(vol, attr_len +
>>> +                                       ntfs_bytes_to_cluster(vol, lcn_folio_off +
>>> +                                                             end - offset +
>>>                                                                vol->cluster_size - 1));
>>> -                     vcn = ntfs_pidx_to_cluster(vol, folio->index);
>>> +                     vcn = ntfs_bytes_to_cluster(vol, folio_pos(folio) + offset);
>>
>> Hi Kyungjae,
>>      Thanks for the patch.
>>      ntfs_pidx_to_cluster() in ntfs.h has no callers left after this
>> patch,it can go as well.
>>      What do you think? Looking forward to your opinion.
>>
>> Thanks,
>> Baolin.
>>
>>>
>>>                        do {
>>>                                down_write(&ni->runlist.lock);
>>> @@ -4052,11 +4063,6 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
>>>                                }
>>>                                up_write(&ni->runlist.lock);
>>>
>>> -                             if (vol->cluster_size_bits > PAGE_SHIFT) {
>>> -                                     lcn_folio_off = folio->index << PAGE_SHIFT;
>>> -                                     lcn_folio_off &= vol->cluster_size_mask;
>>> -                             }
>>> -
>>>                                bio = bio_alloc(vol->sb->s_bdev, 1, REQ_OP_WRITE,
>>>                                                GFP_NOIO);
>>>                                bio->bi_iter.bi_sector =
>>> @@ -4064,8 +4070,10 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
>>>                                                        lcn_folio_off);
>>>
>>>                                length = min_t(unsigned long,
>>> -                                            ntfs_cluster_to_bytes(vol, rl_length),
>>> -                                            folio_size(folio));
>>> +                                            ntfs_cluster_to_bytes(vol, rl_length) -
>>> +                                            lcn_folio_off,
>>> +                                            end - offset);
>>> +                             lcn_folio_off = 0;
>>>                                if (!bio_add_folio(bio, folio, length, offset)) {
>>>                                        ret = -EIO;
>>>                                        bio_put(bio);
>>>
>>> base-commit: 5d353714fb45847a841faf7b95bc21eec347249f
>>

