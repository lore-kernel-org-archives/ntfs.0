Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100328;
	b=2zR61rhFj9eOChk7i8XoBY8026DQLm32x8YuKZM+lYXbWmgzbSNdbSEajs7MMsWgbQ/g
	 0s/bBn1aCu+6CpiD0x2f7t8bYE6VI4Dl1DN8tPgH/DxF4yeFUXuzw7j5WspfFJ2iYzeoW
	 2NS7o80iHDgmD17n/fQ2QeOK31xoFg8NyWpOCAU7QxQGSKBbT9MW5i2sFwjHQzdV7ShcB
	 ghAm+yoR2Eo9GMHQWrPhJAbne+ZptjPNVSOf8D9tbfg4eQ2cg2hP0X3K/f0+R/J9lH6oQ
	 8VkweTlVQbb1UkodldF4HGdRqTajbgwE0/Je4INtwK5TZEeuJX0cyUSEo6m7TCJW/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WVfVkpl5nGJi+I6TTFRbH4RjN3gawujLgNgI6EUCm0g=;
	b=QluHDu8FuxDyCQP+wf8xjzdL7/ggmsnykMdOcbVsYLQUUmfSSjabjNJ0SW9HMJ/ZjdJg
	 oEdxmj+9Diw3FeQMQzTZtCGCFEyJhn90smmRa9p94hK5KPvoCfedceskcLhPp28+Ecp2q
	 7psGsJW6bYDNBgT+a/3tNfl8V0491bkVFezBvK77T/Hf6b1jmhWcpuLWt94gDq0MNx7dN
	 9ITIXqcR4dT7cAPH7QFzYtEwmDoKyBkgzwxuBawONRItf1oRTDcgI2p/SsAv3w30kghTl
	 E8OYOtS2nm2Fm5wK5UtvunLNyTye27c/rUyB5oLPnnpzwnwC1p8fDMie5cJMglQtHFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ac4Gv+lj;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF72606A32A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 04:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF72606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ac4Gv+lj
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so7117069a12.0
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 20:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100328; x=1796705128; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WVfVkpl5nGJi+I6TTFRbH4RjN3gawujLgNgI6EUCm0g=;
        b=ac4Gv+ljJHRKMkyhxPtBbIwbY5NDkfr4DtXwMrUhIFMPhsbtnNMwuzMU19UTDiDPyc
         ECtT7IznL7EaHUcGsnuTUNEFzEGx2yRTiu/n5hxDqmUmYAEtFqdh8d5T9MPNDzhYVYDb
         kstPVn1+5lMx7Zxne0dEWVKkQ01vQSsDj+cQPpB28+asZbKnFi2EnuhIbUxm6IdhoiYb
         y2j57L+kSKYwz88NZ1jYxmgzI0EulCgJ9YvPqYanGu3ydZl43eNYkx30aUEayoeEYTYW
         yc5Uk2IK7wvYIG5oie0A/ALqIHb+mrON/v6rHk4O/wj79lGXhjkKgt+ca9l4UBbWR3Yj
         Ns5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100328; x=1796705128;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WVfVkpl5nGJi+I6TTFRbH4RjN3gawujLgNgI6EUCm0g=;
        b=NUgv+cUYqr2pux640gaGSxLgdUyiA+uzFsPjNLYo7xgzmENGLOKjBlBcHN2NKGJ4/0
         KRpM0KWL47TIhjoHEUv2O2Kso+laVLoD0AZ81m+VzJXcc0s73D+FuCu0Pd1Jj6+3EIjU
         7m7DhmNHI+pGZsXe4h4HbiiOaBTaoj7CeOtHSqTHcrplI5PoTaDIF4UKyM1nrM8yVfSy
         UVXo73HIuZfOtqkpyX8pwG2r0LtjDF32M0HS2dIpsiozKPAWroJRoDjXeERVQYh19RZG
         nG4G+DTv9OGC1bayv/zIMNqPsnY5ZuHb/8C1vQ7WTXEmSrl4xJ8ZIpTSbss/sDOE9X/9
         YRIw==
X-Forwarded-Encrypted: i=1; AL+hErEPBXVH+0h/cpI1IGsHHt/Jt6BJ+Q7Wojsest8Wc2TNjtmjIpDveQ9iX6y+04jduv/Ig8DD@lists.linux.dev
X-Gm-Message-State: APuU4Z+duCdqqCvbMHhPBJLgwz+0Y30X+N4GYJ5cB9y7tnTsrNxfr5Rv
	qGgM0C1V48Z1xlFWk4eRSMVlmLwAJFjQ1kjKcOM4gNjW9SsqVttBvtUe
X-Gm-Gg: AZFdTZfw6mi1vm/0dvaWI0sKXqv61vBWgP04+V+tHJr6pPwoY1sJsX0P8VXVqTCTKoq
	WJ0hUrSz1dMlSnvHrI+puzenagNnie0I/yw4FAYtwyaBcrVfOqmdOuM4qKRDIlKKsg6qxwkUdoW
	VLfdEJuKcyQkafPrDB4/K2T9BML/YpErd7MHMEaNyCvKnu3p3GNziL54BRo9qIQV+x/ccJXeNuT
	edKyWv1AVB/jdvHez0ipOhfDzyA8X1kKaKHL9Os+jaUztJwtbAU9u7PnUHsSAhoPEwdxq4k6vRD
	dS7YvMzoeu3/JhGSCmSC4kN6hAj5BfEpRGPU/KrPQKzYQEkPHLh8YnBssOM7PLZDysiYO38uX4h
	cLQCOQC/Cpgn/F6KqJLSq2ceEehl3LwdDIJPyxZzLd/MvjQmGL2fnnlVOs1PVLgshsD7Xi5whfC
	OGt97F70JC/mTLQ/HwSSxgFZ4Cwgf682jo3pwqwfjVVk7yiB8dNB5TDo9EGGerm1Pji12ctj8zu
	vok/gSQZCUV0HxajBKXXSD7kY4EP0WMBKjN9onw8xLh+nm/ZrIorJnFKlgLOCR0JY9Cft9Jpqzc
	Pr0KuT2KpEmj2Ubd5AQ=
X-Received: by 2002:a17:90b:4e83:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b41c956a0cmr35901695a91.53.1796100327731;
        Mon, 30 Nov 2026 20:45:27 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cff4c1asm19029157a12.15.2026.11.30.20.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:45:27 -0800 (PST)
Date: Tue, 1 Dec 2026 13:45:24 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Hongling Zeng <zenghongling@kylinos.cn>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/6] ntfs: roll back the size update when the
 attribute lookup fails
Message-ID: <aw5Q5Mpd5xWCYmqM@hyunchul-PC02>
References: <20261130030708.59798-1-zenghongling@kylinos.cn>
 <20261130030708.59798-3-zenghongling@kylinos.cn>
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
In-Reply-To: <20261130030708.59798-3-zenghongling@kylinos.cn>

>  		if (ret) {
> -			ntfs_error(sb, "Failed to look up attr %#x", ni->type);
> +			int rollback_err;
> +
> +			/*
> +			 * The truncation already happened, so undo it
> +			 * before returning the error.  A resident resize
> +			 * shrinks the value in place, and the conversion
> +			 * to non-resident uses FGP_NOWAIT, so it never
> +			 * sleeps on a folio under mrec_lock.
> +			 */

Could you trim down comments in this series?

> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size)
> +{
> +	struct ntfs_inode *ni = NTFS_I(vi);
> +	bool stream = ntfs_inode_is_named_stream(ni);
> +	unsigned long flags;
> +	s64 current_data_size;
> +	int rollback_err = 0;
> +
> +	if (!stream)
> +		filemap_invalidate_lock(vi->i_mapping);
> +
> +	truncate_setsize(vi, old_data_size);
> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size = ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size == new_data_size)
> +		rollback_err = __ntfs_attr_truncate_vfs(ni, old_data_size,
> +				old_data_size);
> +	mutex_unlock(&mrec_ni->mrec_lock);
> +	if (rollback_err) {
> +		/*
> +		 * The sizes may be inconsistent now.
> +		 * Mark the volume and sync i_size with
> +		 * data_size.
> +		 */
> +		read_lock_irqsave(&ni->size_lock, flags);
> +		current_data_size = ni->data_size;
> +		read_unlock_irqrestore(&ni->size_lock, flags);
> +		i_size_write(vi, current_data_size);
> +		NVolSetErrors(ni->vol);
> +		ntfs_error(vi->i_sb, "Failed to roll back the size update: %d",
> +				rollback_err);
> +	} else if (current_data_size != new_data_size) {
> +		/* A concurrent write took over the extension. */
> +		i_size_write(vi, current_data_size);
> +	}
> +
> +	if (!stream)
> +		filemap_invalidate_unlock(vi->i_mapping);
> +}

Could you reuse rollback functions which were introduced by the patch [1]?

[1]: https://lore.kernel.org/ntfs/aw4WTiSNWO7JYxww@hyunchul-PC02/T/#t

-- 
Thanks,
Hyunchul
