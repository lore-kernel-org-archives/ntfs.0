Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166917;
	b=wkWzocKGfjaEyRwkUJCuAKHrfKkIYnOxtwYB6DGlRMo5H3xvWIsFgC6yBPz8xQP5mYMP
	 DR9CJHcaaw4nU4gp/HRGAr8bwZN4RNZS7XPtPefqt49DerRuhskLr/PLqw6u0hrKKNI/h
	 iZTMjviFrvyu0+y6OlgdtnTcfXOdtOs8HtDt5IE9Lw722tbNxneLtus4dqKoGk0aUKaJn
	 gMTkL3YPEo1xBy+XC5hPjJytefViOFsWjw+5Oy6pilL9rA9q+lENw1Fgcdl/cY8CypoXs
	 DfDvWf0gdbJQGURDS/yqacmpZg6lmAnRqxmzDTQQD3JNRT//fT0waU7uaeH1AEqLgGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166917;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=l62P2CON3krfT1myBgDM3ABpWp9M6c4wdGbvmsUEnGA=;
	b=Q0jyXhYaAqDeDeldIdBBd32cEoD+Kz8bPHPEtI9zmn+9xcYwy+cZTi3XGWGGXLpphiyA
	 XbcdCPla52qSk1evDpiG09Wc5cGLPeBN0wRdG/0UgwPC47SoRR1eB9H0pGA9YcD7aJU7G
	 rRUBeX58YYsstnEMX83XNO3VmFld/W2J10iNm25V16IRjL0CI7qOPuca1i+2AYuC9OgxW
	 dMWttavAM/YOOjejhvnPdBPMdpMtTu3dUQcCGgj3/oP0ifN1ViQW9wZ3uVb7efCxho/2w
	 nWaxG61z10jknObtDqspWGrR+Ye03zvcV235tLM1B4uSDVOlI/UG+8yA0I8pCUXHKZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MrSI0Y8k;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63520606A322
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 02:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63520606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MrSI0Y8k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=l62P2CON3krfT1myBgDM3ABpWp9M6c4wdGbvmsUEnGA=;
	b=MrSI0Y8ks0FaEAQJPq/5WGwRPgOB8jHVbBoBbE/GCSeylI1T3KzUMhesZJPzLj
	5AF1jDyyGCoKrXP3rt9cc89vmnycNgfCwXP5dm6y1OniZuWTbOPp8raJmyNmuvxD
	91cP+QQSwGst81G3rfFQS9tHPX2bDmOceqsgTvTrnoNkg=
Received: from [IPV6:2409:8950:6ed:703:72fe:cbf9:848d:f482] (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3_9pz2S1rP0tRQg--.33790S2;
	Fri, 25 Dec 2026 10:48:20 +0800 (CST)
Message-ID: <033d7c34-4346-4af3-944a-8133e616d23e@163.com>
Date: Fri, 25 Dec 2026 10:48:19 +0800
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
Subject: Re: [PATCH] ntfs: fix mft_zone_multiplier being rejected on first
 mount
To: Luciano Nery <luciano@lucianonery.dev>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224102628.1988111-1-luciano@lucianonery.dev>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261224102628.1988111-1-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3_9pz2S1rP0tRQg--.33790S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF48CFW7ZrWDJFyDtr4fKrg_yoW5Xry3pr
	WfXw15Aws7XFW3Kas2ka1rt3WFvws7JFyY9F92gw47Jw1kJry7ta4UtF18uF48urn7Xa1j
	qry8tFy7WayUZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U4v3nUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hS5hGst2XTydgAA3s



在 2026/12/24 18:26, Luciano Nery 写道:
> Mounting with mft_zone_multiplier set to 2, 3 or 4 always fails:
> 
>    # mount -t ntfs -o mft_zone_multiplier=2 /dev/loop0 /mnt
>    ntfs: ntfs_parse_param(): Cannot change mft_zone_multiplier on remount.
> 
> ntfs_init_fs_context() sets the multiplier to its default of 1 before
> the options are parsed, so the check that is meant to refuse a change on
> remount sees a nonzero value on the first mount too, and only accepts 1.
> 
> Do the check only when reconfiguring, and compare with the value the
> mounted volume uses.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Opus 5.6 subagents.
> 
> Tested in QEMU on an image made with mkntfs. With this change the values
> 1 to 4 can be mounted and show up in /proc/mounts, changing the value on
> remount is still refused, and remounting with the same value or without
> the option works.
> 
> Fixes: 6251f0b0de7d ("ntfs: update super block operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> ---
> pls dont judge me for the AI, I already got another model, but I didn't
> want to throw away the limits we got for Christmas and already had
> 
>   fs/ntfs/super.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index a939484a01ae..1a172be72ae1 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -178,9 +178,11 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
>   		}
>   		break;
>   	case Opt_mft_zone_multiplier:
> -		if (vol->mft_zone_multiplier && vol->mft_zone_multiplier !=
> +		if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE &&
> +		    NTFS_SB(fc->root->d_sb)->mft_zone_multiplier !=
>   				result.int_32) {
> -			ntfs_error(vol->sb, "Cannot change mft_zone_multiplier on remount.");
> +			ntfs_warning(fc->root->d_sb,
> +				     "Cannot change mft_zone_multiplier on remount.");
>   			return -EINVAL;
>   		}
>   		if (result.int_32 < 1 || result.int_32 > 4) {
> 
> base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c

Hi Luciano,
    Thanks for the patch.
    I tried it in QEMU on an mkntfs image: the values 1 to 4 now mount
and show up in /proc/mounts, where the current code only takes 1.
Remounting with a different value is still refused, and remounting with
the same value or without the option works. An out-of-range value such
as 5 used to fail the mount; with the patch it mounts with the default
of 1, as the warning there says.

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

