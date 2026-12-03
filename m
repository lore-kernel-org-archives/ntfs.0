Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295460;
	b=4tRQhyCIHu0NJyYMyuGF7VejRQGFAbfY+rnpuXSGxdINCJdjIcoXowL79CdjPwJS6FZk
	 LB0KMZh/eKKr0a4dgQRdtR/LTzSczgEeak/+G4RwYuKLDE/+DEermx2P969/PFCY6N5TT
	 4EmMqA6j59Ozjl8qjD8GcphqBLLd9XaNnB1h6RqDJAbIXMOF/7ogLDSlsqnVzLAeAf38P
	 KRBX5buD5MipoMoNFo7J3BcUZoRhi75MF7QeNUEiPTNsdU85TBY2Q2Qd3maEIgD24XTMA
	 k0JkHEycITrqBYwwb0JpRnkKzVZ1NSKYr8l2p5wtRQFc4jzd/YTrCbHtwCddUYXu+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295460;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=UQhwZJjmOlh1Ml9LEGNyfOrC3IsEy5Ae/MHhPTXZ7C0=;
	b=3VWSBGeHbvr/9nre4RFQDds4dp6xU0mr9eYCpcSgf27zqxPMa9nP3N4FMy3JQ/qqS4o2
	 6wSGggw577RbUIdJ5TUdig0OZpJr7+CuRjlC/0728C06gh3CXqPZ7n1g//oqxWJRH6Yex
	 uhroZ8lS4I0hcFegUccZeG5tmXG+yE9BG1Qm2Kw330efYYuUvZ4QA+mhLH3X09AyAdPNs
	 psZURPngCeqT/JA8+CMt51E5ilDR7sjqa6P85SaX9g1KVcNHFfG2ARpumcpVOqZkSMCov
	 tdBjIll/3t5mnlVLYQwKX3tsXjqjDD+mHiJ6rTpfJuV04mKtehK8NDaJZfkMXISerpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bWtTxlBW;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296D4606A32C
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 10:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 296D4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bWtTxlBW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=UQhwZJjmOlh1Ml9LEGNyfOrC3IsEy5Ae/MHhPTXZ7C0=;
	b=bWtTxlBWitlnwH+s9z6/S4jHtR+jEJkabr5FOKFLVBecYnWdGrbV01RGNXA3dN
	WEuDRzh3k/vtI1EbP8bSRjUy8HiSMY6aLFcM6mkBQoTGT2afoPJhNreIV+gvEs+m
	1W8/XNsbpsGcDbVz42E6Hfu97rcH38/POGnFuZkFlK35k=
Received: from [IPV6:2409:8900:1ac1:a242:fb90:6458:4b25:9f5a] (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3H6YRSxFrBaKPMA--.56200S2;
	Thu, 03 Dec 2026 18:57:24 +0800 (CST)
Message-ID: <5e66e5c2-2cc2-4629-b310-9783a7e77ae6@163.com>
Date: Thu, 3 Dec 2026 18:57:21 +0800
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
Subject: Re: [PATCH] ntfs: fix negative timestamps corrupting stat output
To: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261203091416.158729-1-koray.fra@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261203091416.158729-1-koray.fra@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H6YRSxFrBaKPMA--.56200S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw1kWr45KrWUKry8KFW3Wrg_yoW8ZFy5pa
	92kr1jkrWrJryYk39Fkws8ZFyIva43trWjgr1UKryxZ390qwnrtryYvr1Iqa47uFWv934r
	XFs7Wr4jg34UZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U8EfwUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hT2wWsRSxS0sQAA3p



在 2026/12/3 17:14, koraynilay 写道:
> When reading a timestamp before epoch with sub-second precision, fs/ntfs
> converts it from on-disk NT format to Unix format without normalizing
> it, leading to the nanoseconds field being used as a negative number.
> This leads to a garbled stat command output and violates a struct
> timespec64 invariant, as documented in the set_normalized_timespec64()
> kernel-doc:
> [...]
>   * Note: The tv_nsec part is always in the range of 0 <= tv_nsec < NSEC_PER_SEC.
>   * For negative values only the tv_sec field is negative !
>   */
> 
> To test, fstests' generic/815 can be used:
> 
>    --- [...]/generic/815.out
>    +++ [...]/generic/815.out.bad
>    @ -1,3 +1,3 @
>     QA output created by 815
>     1960-01-01 01:01:01.123456700 +0000
>    -1960-01-01 01:01:01.123456700 +0000
>    +1960-01-01 01:01:02.()*+,--00 +0000
> 
> Fix this by using set_normalized_timespec64() in ntfs2utc().
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> Small fix, which I forgot to do when I switched to fs/ntfs for the ptime
> patch.
> 
> Note: generic/815 is currently in the patches-in-queue branch[1]
> 
> Thanks,
> koraynilay
> 
> [1]: https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/commit/?h=patches-in-queue&id=32ca1b0b01931ae9ce35733bea8bae1144d1fac4
> 
>   fs/ntfs/time.h | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ntfs/time.h b/fs/ntfs/time.h
> index aeed195bdcda..99eceaf7b90e 100644
> --- a/fs/ntfs/time.h
> +++ b/fs/ntfs/time.h
> @@ -82,6 +82,7 @@ static inline struct timespec64 ntfs2utc(const __le64 time)
>   	 */
>   	ts.tv_sec = div_s64_rem(t, 10000000, &t32);
>   	ts.tv_nsec = t32 * 100;
> +	set_normalized_timespec64(&ts, ts.tv_sec, ts.tv_nsec);
>   	return ts;
>   }
>   #endif /* _LINUX_NTFS_TIME_H */
> 
> base-commit: 329758f9d73b0ec537302c23c0507bbb2d495263

Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

