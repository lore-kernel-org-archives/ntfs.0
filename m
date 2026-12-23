Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047224;
	b=Dlc6ep2L/RSkVc5Zl1OHvsA9sbpu19150f0uIuOYaVXiX/Sa7BQW3+I0SPX9t6VlWB9E
	 JBuCLM76dFZgS0ugD6klOIv/6KReJaaD8z1qDWUr1+xOqrsYPeCQlyqhxwaCcNvrRd2tE
	 RcbhDFg3kXnh0bUiTPBhld3YObRQ+7hVp1bNwiTDzmTE32yh2UhYjNP+I/hYeblOlRg0O
	 gqD+YZPqAoq02BzfgVxuColh9wsUE9wzFVl1empNjAAHLINXGlLVG+SNQ8LC5PrDpWR8h
	 SPMUpcFkyiciAJGTh/eqyUPXVo+ywzos1coWBGx8wgSvoH5HCDQtkcPls+EdWkr6ZGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047224;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=loD21M35mnnsD29+UKzeRPv9K4zPnHSs9u9vZ3xYIFI=;
	b=Vh1fTeTMZK0KXXNn3Z7HCZAiPlklZ0VOD+8XVLXCM/ZPFjJ8v3x21OohkJKztR+Q0VSP
	 Gx21LLpE6Z6SltqyTVYpHvb4ZBjp1YVmoG4OJ1RgXg9+igZEDEzaFbjTylXKJB/z6b/OQ
	 C/+mqSaZ0aQMgobHZ9rFMCAZPA42hDJBJgzSJ96h3LyX6t8IR0fgboUUPS1cspS+bsMa6
	 9uDGSrLuOXUhCrD2FPF+iDnzdPjcIV9y/NPuiEXMn83EAw7z3w/8Xu6KIPMv6XPb2HERa
	 h2c+RARaTR6F5TtzfzfAI6b7Avk4/TNT4G3Y6GERMV3k+ZtVAO/J9vilW/WXc8ZnPBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="RMMMP4/g";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F6E606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RMMMP4/g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=loD21M35mnnsD29+UKzeRPv9K4zPnHSs9u9vZ3xYIFI=;
	b=RMMMP4/gzUW5W8RS8zkeiNNqE25vkokc9ZQNQOVmPKGWpx77VKTPLkChU96vxY
	DHcsD5kB44cTsnarMMQPx6Frs5ez0AfBxqQL75Qf1xwIx3857so45EptnhyV+GUu
	SaWpS2LqWDZWF4BrAoiE1LnArdbXcEHe2FniO2nOimpwA=
Received: from [IPV6:2409:8951:626:808:30e0:62ed:ed69:17e3] (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3XzuzBSxrJNi1Rw--.16357S2;
	Thu, 24 Dec 2026 01:32:35 +0800 (CST)
Message-ID: <2c7c1c07-1930-4182-addc-556976680192@163.com>
Date: Thu, 24 Dec 2026 01:32:35 +0800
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
Subject: Re: [PATCH v2] ntfs: remove the extents when collapse range frees all
 clusters
To: Kyungjae Lee <holyting07@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev
References: <20261223130936.350622-1-holyting07@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261223130936.350622-1-holyting07@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3XzuzBSxrJNi1Rw--.16357S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuw1kXF1xXr17Zr17ZrW3GFg_yoWxXr4kpF
	Z3Cr93Kw1qqwn2grsrKw48Xa4rWw1rKryjg3y3tw1IkFZ8Z3WxJr13KFWrXrWSvrZ5tFn8
	ZrWqg347WrW5ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U4Vb9UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hRUH2ssBbQlVAAA3y



在 2026/12/23 21:09, Kyungjae Lee 写道:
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
> The mapping pairs update stores allocated_size first. If it fails after
> that, data_size and initialized_size on disk are still the old ones and
> above allocated_size, and the inode does not load after the next mount.
> A collapse of part of a file already has this problem. Store the two
> sizes before the update, as ntfs_non_resident_attr_shrink() does.
> 
> Once the update has succeeded, no record maps the collapsed clusters.
> Making the attribute resident is optional then, so do not skip freeing
> the clusters if the lookup for it fails.
> 
> The problem was found with an AI assistant using a stress test, and
> the fix and this changelog were written with the same assistant.
> Tested under QEMU on x86_64 with KASAN and lockdep.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> ---
> 
> Notes:
>      v2:
>       - store data_size and initialized_size before the mapping pairs update,
>         as Baolin Liu suggested;
>       - free the clusters also if the lookup for making the attribute
>         resident fails;
>       - rebased on "ntfs: make the attribute resident under the runlist lock in
>         collapse range", which changes the same lines.
>      v1: https://lore.kernel.org/ntfs/20261222111540.3098627-1-holyting07@gmail.com/
>      
>      Applies to ntfs-next at ac9b790b8ed2. v7.4 and older need a backport, which
>      I can send. "ntfs: update the in-memory sizes under the size lock" (v2 2/5)
>      changes lines in the same function; I can rebase on it.
>      
>      Allocation failure test: collapse a file with five extents, fail one slab
>      allocation per run with fail-nth, remount, and look at the file. Files
>      that do not load after the remount:
>      
>                                          v1             v2
>        whole file                        13 EIO,        0 EIO,
>                                          4 ENOENT       4 ENOENT
>                                          (53 runs)      (54 runs)
>        clusters 100-299                  9 EIO          0 (37 runs each)
>        clusters 400 to the end           12 EIO,        0 EIO,
>                                          3 ENOENT       3 ENOENT
>                                                         (48 runs each)
>      
>      The ENOENT cases are left as they are. ftruncate(fd, 0) of the same file
>      without this patch also ends in ENOENT in 4 of 55 runs.
>      
>      After a failed update of a partial collapse, extents of the same file can
>      still overlap on disk, with v1 and with v2. With v2 the file loads and can
>      be deleted; clusters that no record maps any more then stay allocated.
>      
>      Also tested, 4K clusters, KASAN and lockdep:
>       - the case this patch is for: no clusters mapped by a record but free in
>         $Bitmap, and no clusters shared with another file;
>       - collapsing a whole file with one and with five extents, a sparse file,
>         clusters 100-299 and clusters 400 to the end of a five-extent file,
>         and writing to the emptied file again: sizes and contents as expected,
>         offline check clean.
> 
>   fs/ntfs/attrib.c | 41 ++++++++++++++++++++++++++++++-----------
>   1 file changed, 30 insertions(+), 11 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 45c01b1..1de04f0 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5998,14 +5998,6 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
>   			ni->initialized_size = ntfs_cluster_to_bytes(vol, start_vcn);
>   	}
>   
> -	if (ni->allocated_size > 0) {
> -		ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> -		if (ret) {
> -			up_write(&ni->runlist.lock);
> -			goto out_rl;
> -		}
> -	}
> -
>   	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
>   	if (IS_ERR(ctx)) {
>   		up_write(&ni->runlist.lock);
> @@ -6021,12 +6013,39 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
>   		goto out_ctx;
>   	}
>   
> +	/*
> +	 * Store the sizes before the mapping pairs update stores
> +	 * allocated_size. If the update fails half way, they must not be
> +	 * above allocated_size, or the inode does not load after a mount.
> +	 */
>   	ctx->attr->data.non_resident.data_size = cpu_to_le64(ni->data_size);
>   	ctx->attr->data.non_resident.initialized_size = cpu_to_le64(ni->initialized_size);
> -	if (ni->allocated_size == 0)
> -		ntfs_attr_make_resident(ni, ctx);
> -	up_write(&ni->runlist.lock);
>   	mark_mft_record_dirty(ctx->ntfs_ino);
> +	ntfs_attr_put_search_ctx(ctx);
> +	ctx = NULL;
> +
> +	/*
> +	 * Do this even if no clusters are left: it removes the other extents
> +	 * of the attribute, which ntfs_attr_make_resident() below does not.
> +	 */
> +	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> +	if (ret) {
> +		up_write(&ni->runlist.lock);
> +		goto out_rl;
> +	}
> +
> +	/* This is optional, so a failure leaves the attribute non-resident. */
> +	if (ni->allocated_size == 0) {
> +		ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
> +		if (IS_ERR(ctx)) {
> +			ctx = NULL;
> +		} else if (!ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
> +					     CASE_SENSITIVE, 0, NULL, 0, ctx)) {
> +			ntfs_attr_make_resident(ni, ctx);
> +			mark_mft_record_dirty(ctx->ntfs_ino);
> +		}
> +	}
> +	up_write(&ni->runlist.lock);
>   
>   	ret = ntfs_cluster_free_from_rl(vol, punch_rl);
>   	if (ret)

Hi Kyungjae,
    Thanks for the patch.
    Looks good to me. Tested on ac9b790b8ed2 (4 KiB clusters, QEMU)
against ntfs-next: a whole-file collapse no longer leaves a stale extent
behind,and 42 whole-file collapses under fail-nth, each followed by a
remount,all load afterwards.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

