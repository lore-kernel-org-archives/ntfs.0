Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170216;
	b=Ym9EPEhI2a2RpR8UYVniU+u3UVaER5EdfL69zNNuGmptKMXZAoGBppt1qIgkQmBDuPjo
	 841WHtG5Q3rN3T9Q7K5m2KdQ/uqPynFKXNI+FHbfkwWDzmAKYXSeAAqLOpk033Uhkaq3i
	 vcm+OV7ILGLKA8cvvrb9dKWfgmEf4vrr3v+ui4eE8L9M9eVBiSBQcvEwDgBztF5l8DXY4
	 kVvPd/hqq4Gmr76VbnUcdCz7GkfXTsS8m+rtj3Wz1KMv2eysb++w6MYDOQ1xmqssMwxnq
	 JTOzu8xgjxKqU6SNwcDwIfbMiq8W9BZhpa9tFhTbbnDFXS/mDmXcyIs/qYQl9Sf79Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VKu5zzZhdcw3Tv8rTURaD3NnoaxPTIGwX383ipZZWEA=;
	b=bA30oLEHkQ9kt/q0r0n3YsXGpLJyQO7JH/jtm0OthFkCPPGfbTLxaxwnbMYGpbP4y3q8
	 ASIQvyCNc8GB6TslbVPBJSuS+3ETyf8/CTwEOjb5QM6EzHj+BgQyTk5Rn9CvdOaaLWn59
	 53qesuM5L3S8XbZeY2z94bveXDPdm9+8pWwC7VyEQTFsoDjQAbY36dWJ9MHSNGPLbaQ5J
	 wFKkCmBIpZSHW2FAkTeMCDub2ihNmohzxRd54pXExe6P+3tHMxg6qUjwxdmvUHpWYfMnt
	 ai3pFSg6UgLc4ZLPxucdx2S+AUlc8G8IoN5UEyKLvEv4rkX9SJbMZBSKtKFUELE3zDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qomXeV6n;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B453E606A320
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 00:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B453E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qomXeV6n
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso8658815a91.2
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 16:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170215; x=1796775015; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VKu5zzZhdcw3Tv8rTURaD3NnoaxPTIGwX383ipZZWEA=;
        b=qomXeV6nb5HLUT/w34jLJzo29YW1ULYlrSbxFjbc1iZg3Z0Kpv/aXqAR9eS2Q0S+lu
         6XGn1Tx+kSvg+lmjXBMgPa6LbzRmRgm5JYIgFiat0YjutBxe/IwLyZosnCeggbwIJS6m
         UJN5U8cVk3AgA3c7WVf+3L3myOFLf6sMzrNvMNwVSO8V0EqsOBqDliIvxSEccmGqX31u
         gO9FBKD2bv2DoL3T3R6oafEoDjkGX8VggWXl+jZyiaZECL2JHeRp54X9tN/FnZ5/GJNL
         wUjULMJqRbnrp8/NZTAfoKo56fLkncmfRjxp+6VA1Kx0JtrTsoF7z2sEd793WiWWBxBk
         wMcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170215; x=1796775015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKu5zzZhdcw3Tv8rTURaD3NnoaxPTIGwX383ipZZWEA=;
        b=bGB6uocjN1vpjp/n1mmX1aDLb5Q/wgwy9IYOg41/w3YJBu7X25Bo1QSsBavLhMCCH0
         ZULbR2xxsHr4pzosTxllm6md+lLjwPXHqlQJc1gMyzhSrkfm1PbQkWNMQ0V17c9qkIJ1
         TU3Qh0H+ZjEU/yO5g4RInj6UCBpM+I0vH9sIQkXyeKLdJ43o68NQLL5fZwmKZ/HioauL
         qhKnroo+72zbXe7bJYXhsrPQu6pUt68FRmADV34Yoj6AQaES/o4ioUGNOI17/eO3rDJD
         bNbZqYAe9xFgxFUG8ExKe+Zd11vfsSBwKM3sAVJvZz2m8N7+xBo/hINAuHXIcFFtr3XY
         f3sw==
X-Forwarded-Encrypted: i=1; AL+hErHgyVE7gtLodI/qNLrOMe+qSLqoo1hrvLXwX3r2mSR8JhV4jOKNZ/g4k/PigwjKIaJmOIqJ@lists.linux.dev
X-Gm-Message-State: APuU4Z9kwkUJqu4IJZlGRygOTeJG5xxIJsEgYJsrHlewx4nXryn7CZdV
	BhSkBePLuxYfWN9gvrLrVYhbah9/nQzDA19EbQ1VBhxP6yu7GRvDCjyp
X-Gm-Gg: AZFdTZcJhArnD/ddMrju63Wfp2rbyQWGUbpzJRF1oGRhHvK4Q2yjmH1jYjrQbhQfu35
	T0TO4mIJuuh/FicLFhTxqSHdFb0YA5Bx13AP/d5JcV5M3jAn7OAZEiCk708tJkT5K0FLZ/lsTdK
	g28P9Q3I5LIp5GT629eGRXTMw9QGE4FwbJrp8O8I5e/6riNl7h1tNn4DwBdqbmIXlypfwYsBZoo
	tC3kw0sAzl5JUyfnR0ERK5plaI7icC9rv43h9GVIBCxtJ5/CPSXQejb0t6SIQm1UWKgENLM6NRV
	9QgBRSXjsdtO3TLe//yFFEPgTnGb7ATrW/AVQSkNyVNn50n5PeXngl6eGhJRAQHcA2yECU6PhBo
	02SpXY0k8vxNUehfZb5m5LvpQKItoUZ51QmR3aZksBv5dYMoxoGe26ch/kSk/V9Z2h/DZce0pYa
	xqzn/UjkgkVU6Usz/IfAwt62kB+BgxxbGZLsVFPnMnh2+mjE2RpNdTyLFEw4zXs84arGwyjeIYP
	6g4Vl8Y6j0ofjP86MG3KM+fkqfQMGlCyUcAhNnOgiLX7cv2GT/i58hznNFiwazDmT0/5HQ+OSnH
	Giz93gsdd45YS4JCZg==
X-Received: by 2002:a17:90b:258e:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b4fd896a22mr23934679a91.17.1796170214702;
        Tue, 01 Dec 2026 16:10:14 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm44234600a91.5.2026.12.01.16.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:10:14 -0800 (PST)
Date: Wed, 2 Dec 2026 09:10:11 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Hongling Zeng <zenghongling@kylinos.cn>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v5 2/6] ntfs: roll back the size update when the
 attribute lookup fails
Message-ID: <aw9h4xSFE9uxTUyR@hyunchul-PC02>
References: <20261201111321.747420-1-zenghongling@kylinos.cn>
 <20261201111321.747420-3-zenghongling@kylinos.cn>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201111321.747420-3-zenghongling@kylinos.cn>

> +/* Undo the deferred size update like ntfs_write_rollback() does. */
> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size, s64 old_alloc_size)
> +{
> +	struct ntfs_inode *ni = NTFS_I(vi);
> +	bool stream = ntfs_inode_is_named_stream(ni);
> +	unsigned long flags;
> +	s64 current_data_size;
> +	int rollback_err = 0;
> +
> +	if (stream)
> +		truncate_setsize(vi, old_data_size);
> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size = ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size == new_data_size) {
> +		/* Free only what the write allocated. */
> +		s64 keep = max(old_data_size, old_alloc_size);
> +
> +		if (ni->allocated_size > keep)
> +			rollback_err = __ntfs_attr_truncate_vfs(ni, keep,
> +					keep);
> +		if (!rollback_err && ni->data_size != old_data_size)
> +			rollback_err = ntfs_attr_set_data_size(ni,
> +					old_data_size);

I think this part can be extracted into a helper so that both this 
rollback path and ntfs_write_rollback() can share it.

Other than that, this series looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

-- 
Thanks,
Hyunchul
