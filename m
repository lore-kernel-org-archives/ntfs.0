Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944034;
	b=I3l7GSdur6drfeXIhFRWzFfBdBhsapG2KQ0V9q51XSTeIRSNfdDG8jvjlVYzbhRio+jz
	 v7KKhBiZ6eu6amaQVlHFGOMgK2qQ+qhRjGxZJVpycHmtHIZE+/ZZkYC/EW+JtcCa5rQll
	 8xuXj/HSqrvfnMmJ6FC5yIN9wFV+O729B7Asw7pI5UPmj3a/2wjWHUssV266EACMPC17i
	 Jio3xdkaHmkz0CVSst9HQFTVWNHJo7QEgI8WeUfyt9StcPlqUFT8s53qavsPiPipguScU
	 eX8KAjTwuvMsASJ11hLUeGTTXwE8j4ocwAtP1EivNr+XygeZV2O8G4yUKl07elae6AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944034;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=famXHclg9g69bgwdF5RNdk3P2bztsCo28J9AE7JtLmg=;
	b=WDxOm4rRSABUJTiDzM9nwGS/g5cwX25KnOLNubL8Uc4qipsdeo2fzbH25vSB7l/3fCIS
	 6zTU8YQRyBiQ9W2T84/fz3sZ9uRMMZrLy+E7XS7XHFrO5wDPXRhlxmZdTpRTPi35RTE1R
	 oMeeyH+Mdwa1NfZxf4c6zGdSzMLOmjU//xLqE7wAoPblb6Xj9HxWfv6YNUCYEATRoXGdK
	 Gv42njOe4hnDIKB5GWQlWQ4kpGSue41qu3GxwmdPNNiVA3UMBHo4BvX5FatdIZQByHS01
	 n0OSulDc31/+L/IiUc6k/zD8bZCI7fngobNNwbNKW/VS3QKgbRV9j0SAunm4UV6ZBdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TQimiYk7;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66780606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66780606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TQimiYk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=famXHclg9g69bgwdF5RNdk3P2bztsCo28J9AE7JtLmg=;
	b=TQimiYk7fBWjWp0iriAV37kOeRumOjT7h85/IXQ3uL7T2ubYx20wpm3TA9wn7R
	5vQOK2VI8uRoy7V884J5Dv+jT6f29K99GHHIFfd5CtSiMd637JkBvLCwZBK8Y32l
	RzwlmfqJcA9VT3vJ8Yk2EBKd+HH/VcWXoBXinYOmllE/U=
Received: from [IPV6:2409:8951:626:808:12c7:f917:a010:ca65] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBnan_Ncipram1fNQ--.50356S2;
	Tue, 22 Dec 2026 20:53:35 +0800 (CST)
Message-ID: <535fa9aa-d4f8-4ce8-ae16-0bb2af990821@163.com>
Date: Tue, 22 Dec 2026 20:53:33 +0800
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
Subject: Re: [PATCH] ntfs: remove the extents when collapse range frees all
 clusters
To: Kyungjae Lee <holyting07@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev
References: <20261222111540.3098627-1-holyting07@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261222111540.3098627-1-holyting07@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgBnan_Ncipram1fNQ--.50356S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XrykGrW5ZrW7KFW7Kr4fGrg_yoW7AF4rpF
	yayrnayw4DKr1xWrnrKw48Xa4fWw4rJry7XrWFqr1v9a98Aa1Iqr47KF90vFySvrykJa1D
	AF4qg347W398Za7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g81AGsqcs8I8wAA3X



在 2026/12/22 19:15, Kyungjae Lee 写道:
> When FALLOC_FL_COLLAPSE_RANGE removes every cluster of a non-resident
> attribute, ntfs_non_resident_attr_collapse_range() skips the mapping
> pairs update because allocated_size is 0, makes the first extent
> resident with ntfs_attr_make_resident() and frees the collapsed
> clusters. ntfs_attr_make_resident() converts only that record. If the
> attribute has more than one extent, the other extent records and their
> attribute list entries stay, with mapping pairs that still describe
> the freed clusters. Once those clusters are allocated again, two
> records claim them, and deleting the file frees them while they are
> in use.
> 
> Write the mapping pairs also when no clusters are left, as
> ntfs_non_resident_attr_shrink() does before it makes an attribute
> truncated to zero resident. This removes the extent records that are
> no longer needed.
> 
> The problem was found with an AI assistant using a stress test, and
> the fix and this changelog were written with the same assistant.
> Tested under QEMU on x86_64 with KASAN and lockdep: with the change,
> collapsing a whole file with five extents leaves only the first
> extent, now resident, and no clusters mapped by a record but free in
> $Bitmap; collapses of part of a file, of a sparse file and of a file
> with one extent give the same results as before.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> ---
> Based on ntfs-next 2b1076d09098 (tags/ntfs-for-7.5-rc1); attrib.c is
> the same at d2faffaa16da. It also applies with offsets to v7.4, v7.3,
> 7.3.10 and 7.2.15. v7.1 and v7.2 call
> ntfs_attr_update_mapping_pairs(ni, 0) under the same check; the same
> change applies there by hand.
> 
> ext4 and xfs refuse a collapse range that reaches the end of the file.
> ntfs accepts it, and this patch does not change that.
> 
> If writing the mapping pairs fails, the function returns before it
> writes the new data_size, as it already does when only part of the file
> is collapsed. The clusters then stay allocated.
> 
> Writing the empty mapping pairs also sets i_dealloc_clusters to 0. If a
> failed writeback left delalloc clusters in the file, their reservation is
> then lost until unmount, as already happens when part of a file is
> collapsed. "ntfs: release delalloc reservations of a punched or collapsed
> range" (v13 22/22) fixes that for both cases.
> 
> "ntfs: update the in-memory sizes under the size lock" (v13 3/6)
> changes the same check to use a local copy of allocated_size, which
> nothing else uses; if it goes in first, the copy goes away with the
> check. I can rebase on it.
> 
> Tested on x86_64 with KASAN, lockdep and DEBUG_LIST, 4K clusters:
>   - collapsing a whole file with five extents: before the change, the
>     four other extent records stay in the attribute list and map 663
>     clusters that are free in $Bitmap; with it, the attribute list keeps
>     only the first extent and the offline check finds nothing;
>   - collapsing a whole single-extent file, clusters 100-299 of a
>     five-extent file, clusters 400 to the end of another one, and a
>     whole sparse file: the same sizes and contents as before the
>     change; writing 300 clusters to the emptied file afterwards reads
>     back correctly.
> checkpatch.pl --strict reports only the Assisted-by line.
> A reproducer will be sent privately to the maintainers.
> 
>   fs/ntfs/attrib.c | 14 ++++++++------
>   1 file changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ab27cc1dc78..12a08bb9dc59 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5991,12 +5991,14 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
>   			ni->initialized_size = ntfs_cluster_to_bytes(vol, start_vcn);
>   	}
>   
> -	if (ni->allocated_size > 0) {
> -		ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> -		if (ret) {
> -			up_write(&ni->runlist.lock);
> -			goto out_rl;
> -		}
> +	/*
> +	 * Do this even if no clusters are left: it removes the other extents
> +	 * of the attribute, which ntfs_attr_make_resident() below does not.
> +	 */
> +	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);

Hi Kyungjae,
    Thanks for the patch.
    The fix works: I could reproduce the overwritten data on ntfs-next
and it is gone with the patch.

    One problem in the error path. The rewrite of the mapping pairs
stores allocated_size first. If it fails half way, the data and
initialized sizes are still the old ones, and after the next mount the
inode does not load:

   Attribute 0x80 of inode 0xfd is corrupt (initialized size 28672,
   data size 28672, allocated size 0)

    With fail-nth at every allocation of a whole-file collapse, 5 of 42
cases end like that on ntfs-next with the patch and none without it.
ntfs_non_resident_attr_shrink() stores the two sizes before it
rewrites the mapping pairs. Doing the same here, with a search ctx
before the call above, removes the four EIO cases; one -ENOENT case
from a failed attribute list write remains.

    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

> +	if (ret) {
> +		up_write(&ni->runlist.lock);
> +		goto out_rl;
>   	}
>   	up_write(&ni->runlist.lock);
>   
> base-commit: 2b1076d090983d56320f6054f2b6c2141997429a

