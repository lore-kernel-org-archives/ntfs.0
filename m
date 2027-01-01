Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799457;
	b=z1AYiB4sq0SGYrosuLMLhJ2hATTD258e8IX+6EiMHM6KMR1LGQKgUS0UGtinjXgouY/n
	 vRuW37rU7tc7BnEzNsbGdft5UY5YM+qoLNFkiZ3Dl44yy7dCBmxDqLrdN0vi12TDnQCTj
	 TrNzy+ziWsifVVwWyAWng0vWj1Bdn7JrPsaAykNkJGwqmdQXDTR5ePqbjaVz6gbh7TZhm
	 68K3yTqHU95ixEBe5JW2raZa+AmVuhDaNME3X0xz9unQkNBxiRGXwJLbibGnX6wWh+8Bj
	 tBBkGEctRjlXE2dO7bl6y7ZzEqhmWhx2mPJW6s98ERfbeT3YykBuu8l5hoZjLNbom9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799457;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=9ZhfX9ZKWngiDTWuSPzTWRq2NcvvXgfn1t/3fZ35vjE=;
	b=HVWBZNMFrCbqiUU0WV1qMWsDBWvINel7sHvUtPikKBnWFlHtvFelqk++Q3DngAbIsCZx
	 gTBoXeoHLBvnxSL1FqrR7zN6WJoikW78fG6bVq+yF9C9jm8ab3CGk7ZVOhcLWpYV2Yp6K
	 ukHNgfhr8SUjJbR8zVLt5FarfN65XlfDBF7ldQYEUaASmvxWr2NOwWXFQLkmOjTF7KqX9
	 rR2h0lJO+1BurCuYWsgDiNOjSVdIELNNk+w4nZ+4N7UzpgxaVvLRUIYARjlsUX2sSt8k3
	 KrfZNsdtcwgVeHGL2i8p/qadcJjyTeIgnRjw095KzE0imeyHkjTsvmugW7WJ8+wpGkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X3mYgQv9;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76ED606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X3mYgQv9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=9ZhfX9ZKWngiDTWuSPzTWRq2NcvvXgfn1t/3fZ35vjE=;
	b=X3mYgQv9dHeSkWOoYNbGiwwCF5sMFY6CBsdjQ5oFJ49LqSOBItRZWjRYoD4deD
	18rnAKfuie+T8kGvP4BQOJGLCD+/D9dweKLX30i00AiB7kFiV85yRbKRBy1V7drG
	xkVT8+ArsCZ5lboJQ0+/1ni4SyekW+5hIKwtylRnUs+Tk=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnv1xKgDdrbJQoUA--.12185S2;
	Fri, 01 Jan 2027 18:30:35 +0800 (CST)
Message-ID: <7c8bd590-c65f-4edf-8331-237624caf8cc@163.com>
Date: Fri, 1 Jan 2027 18:30:33 +0800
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
Subject: Re: [PATCH v9 10/16] ntfs: restore the runlist when a hole punch
 cannot be written
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-10-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-10-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnv1xKgDdrbJQoUA--.12185S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW3Aw4rJr48GFW8uFyxuFg_yoWrZFWrpa
	9IvrZxtw1DXws2gr1kKw4jqryS9w4rJ3yDGr1rGw1Fkws8Zw4xtFyUKrsYv3WUtrWUGw1Y
	qFW7u3y7uF4UZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UwyCAUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QvapWs3gEvA0AAA3a



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_non_resident_attr_punch_hole() punches the range in the in-memory
> runlist, frees the old runlist and only then writes the mapping pairs.
> When writing the mapping pairs fails, the runlist keeps the hole while
> the MFT record still describes the old runs. The caller gets the error,
> but until the inode is read from disk again the range reads as zeroes.
> After that, it returns the old data. The same happens when
> ntfs_write_cb() writes a compression block of zeroes, which it does
> by punching the block.
> 
> Reproducer (fault injection): punch 256 KiB out of a 1 MiB file with
> fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE), or overwrite
> 64 KiB of a compressed file with zeroes, with /proc/thread-self/fail-nth
> set to 1, 2, 3, ... and the file kept open. Then read it with the page
> cache dropped and again after a remount. On ntfs-next, the punch has one
> fault site at each cluster size tested (512 bytes, 4 KiB, 16 KiB and
> 64 KiB) where the first read gives zeroes and the second the old data.
> The compressed write has one such site with 4 KiB clusters. With
> 512-byte clusters, where it covers eight compression blocks,
> 8 of its 41 fault sites leave the file different in memory and on disk.
> 
> Use ntfs_attr_replace_clusters() from the previous patch. It keeps
> the old runlist while writing the new mapping pairs, and frees
> the clusters of the range only after that succeeds. If writing the new
> mapping pairs fails, it puts the old runlist back and rewrites
> its mapping pairs. If freeing the clusters fails after that point,
> the error is logged and the volume is marked with errors, but the error
> is no longer returned, since the hole is already in place.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> ---
>   fs/ntfs/attrib.c | 44 ++++----------------------------------------
>   1 file changed, 4 insertions(+), 40 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 2ffb3c73e28..baaa5fcc7d3 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6147,11 +6147,8 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
>   {
>   	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>   	struct ntfs_volume *vol = ni->vol;
> -	struct runlist_element *punch_rl, *rl;
>   	s64 end_vcn;
> -	int dst_cnt;
>   	int ret;
> -	size_t new_rl_count;
>   
>   	if (ni->type != AT_DATA)
>   		return -EOPNOTSUPP;
> @@ -6160,46 +6157,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
>   	if (start_vcn >= end_vcn)
>   		return -EINVAL;
>   
> -	down_write(&ni->runlist.lock);
> -	ret = ntfs_attr_map_whole_runlist(ni);
> -	if (ret) {
> -		up_write(&ni->runlist.lock);
> -		return ret;
> -	}
> -
> -	len = min(len, end_vcn - start_vcn + 1);
> -	for (rl = ni->runlist.rl, dst_cnt = 0; rl && rl->length; rl++)
> -		dst_cnt++;
> -	rl = ntfs_rl_find_vcn_nolock(ni->runlist.rl, start_vcn);
> -	if (!rl) {
> -		up_write(&ni->runlist.lock);
> -		return -EIO;
> -	}
> -
> -	rl = ntfs_rl_punch_hole_keep_dst(ni->runlist.rl, dst_cnt + 1, start_vcn,
> -					 len, &punch_rl, &new_rl_count);
> -	if (IS_ERR(rl)) {
> -		up_write(&ni->runlist.lock);
> -		return PTR_ERR(rl);
> -	}
> -	kvfree(ni->runlist.rl);
> -	ni->runlist.rl = rl;
> -	ni->runlist.count = new_rl_count;
> -
> -	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> -	up_write(&ni->runlist.lock);
> -	if (ret) {
> -		kvfree(punch_rl);
> -		return ret;
> -	}
> -
> -	ret = ntfs_cluster_free_from_rl(vol, punch_rl);
> +	len = min(len, end_vcn - start_vcn);
> +	ret = ntfs_attr_replace_clusters(ni, start_vcn, len, NULL);
>   	if (ret)
> -		ntfs_error(vol->sb, "Freeing of clusters failed");
> +		return ret;
>   
> -	kvfree(punch_rl);
>   	mark_mft_record_dirty(base_ni);
> -	return ret;
> +	return 0;
>   }
>   
>   int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bool keep_size)
> 

Looks good to me, thanks.

Tested with v9: hole punch under fail-nth 1..80 with the page cache
dropped before the read: the hole reads as zeroes and the rest of the
file is intact.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

