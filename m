Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779747;
	b=M0eq3cWG5pZTreCvPgO4T8GV28eT0N/sFtpVCU0+dLWoXGx5547J1CS+VHjy8e1f9UwW
	 4v1E3NnI6wgEegHT4S189qbuQddhOfAx8oqmvI0OEl0CvdndnNAH7qefecPwNNMy8bBpE
	 TyYSpWwObQ88gr5ZdlGyfym9rwG8qSxe680WLwBRn6qCa9fy3bPqrxLdtugV69FQnNGRs
	 8Fev2OPZmiUgvKPI/jH9C91ST87+an5NyOYj5vxAEajf7FnGN5h+0ut5l83BwVG6jQF6V
	 vyIiKoG1Pb1YvdqcqY7F10Ta13chxAOFkD7fYk1qbcZLw3dV+hlW6XAXhF8Mtf+bvGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779747;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=9cgW7xhoKtXvMJv4gMzmDlcdCbKHUPrEYkTT30H3YKg=;
	b=zQszZRTBoNYxEJc41TnmTHT1pyo56tCEAzd179Nn5X4uaJT/t1HNtm3VduXylTossQZ3
	 A/xMgLugNlKffa7K4AMKP8FjVH4M4p+yV/cZ4YbgFjSK3R6lE/P2j5dbQjtPNBfjubPAr
	 RKPdpc7qM4sdDG2+F26RuL0BeAljZ+HyCymDPBQHWp0QqP0je+BcDANg0lGDMyf22dXbY
	 Z4DpBQu2JckgpFgWpzLWDTtN4zJ7xG/NZySNFM0f14/pp05fIFd3/+nekWPcROoVt8jQo
	 db8/zMCkVZv/Z6sucCfxogolHcUln9Uq6BB3brcT4Wu8Kmuz7G8n0h8V0dUjyWp6e7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="bC/4bVL8";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E50606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 05:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bC/4bVL8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=9cgW7xhoKtXvMJv4gMzmDlcdCbKHUPrEYkTT30H3YKg=;
	b=bC/4bVL8UvwgpRX76W/hxtPtpxgh9NWy5M9x6sMT5TphdcCeBchYQ7wiYlo0c4
	iMZZWBQ3DHFETIxwtdrylJylbO3yn7EUzoqoYrdzRZb0cqqe7sD7QOtFe9oA//6+
	bOOvJJE8AE5e+2x/KT60AbWHeomzvnkNqW0oWDyuab1/Y=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAH5hFSMzdr1H_8Sg--.61014S2;
	Fri, 01 Jan 2027 13:02:10 +0800 (CST)
Message-ID: <283ca878-551a-4cb1-a8fd-1b71a331116d@163.com>
Date: Fri, 1 Jan 2027 13:02:09 +0800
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
Subject: Re: [PATCH v8 8/9] ntfs: do not end readdir at an empty index block
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
 <20261231-ntfs-metadata-folio-nofs-v8-8-03cc4734122a@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-8-03cc4734122a@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wAH5hFSMzdr1H_8Sg--.61014S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw1kXr4UWw1DCFWDAFWDJwb_yoW8Ar4xpr
	srCas3Ka12gr17CFn2gF4Utr13uw4FkrZ0y3y5Cws5Ga9Iq3Z7tF1UK3WFvr18KFWfG3y7
	JF4UZr1UX3WUXrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UUPEhUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hKJVGs3M1ItuQAA3M



在 2027/1/1 03:21, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_index_next() returns the first entry of the leaf that it walks down
> to. When the leaf has no names, that is the end entry, which is
> then taken for the end of the whole index, and readdir does not show
> the names after that leaf.
> 
> Walk up from such an entry, as is already done for the end of a leaf
> that has names.
> 
> tests/ntfs_readdir_error.sh in linux-ntfs [1] fails without this
> change.
> 
> Link: https://github.com/xerrni/linux-ntfs [1]
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/index.c | 9 ++++-----
>   1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index 9cdb262a6aa..493c4b60f74 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -2437,12 +2437,11 @@ struct index_entry *ntfs_index_next(struct index_entry *ie, struct ntfs_index_co
>   			next = ntfs_index_walk_down(next, ictx);
>   			if (IS_ERR(next))
>   				return next;
> -		} else {
> -
> -			/* walk up it has no subnode, nor data */
> -			if (flags & INDEX_ENTRY_END)
> -				next = ntfs_index_walk_up(next, ictx);
>   		}
> +
> +		/* walk up if there is no data, also from an empty leaf */
> +		if (next->flags & INDEX_ENTRY_END)
> +			next = ntfs_index_walk_up(next, ictx);
>   	}
>   
>   	/* return NULL if stuck at end of a block */
> 

Looks good to me, thanks.

Tested with v8: a directory with an empty leaf block is read to the
end, 680 names, where the base kernel stops after 336.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

