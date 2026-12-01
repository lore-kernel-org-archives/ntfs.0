Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098775;
	b=i3Tju/wrvDH12yETAWtpYsPyOC9ALRkxRzdlgQ7wl235aQDFN7Lvrbv7Bqg0lHbRMJiQ
	 5Z16it6C0E/HfyZAxplnyIVyBKBQla+3dOp2qu71A7BTjPps5Btb2SZK6UD4qGxOzbAo3
	 19nkKWae166wJToBeR+JYnsZ9g+phh8Rjnqe0JkWa1TXb9zn2OqgX0O7fiQVzBfDvY5i4
	 GQOK0/2YbSHWdqCF91CBfxZMG+MRQkcISDxBoMav0Vc2OI57nLG2xujbyyrt6oVmGSqUr
	 sJv9MuY6V7X9yEivq6zw2mup1V0G83gCEMY/58zfX+6b2esM7Qpv+oKjfe1D59fGbeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IuVPT0NooWLEGuhknl+hI/ACwKjNPofr7O0ohOW5PGU=;
	b=PCHJSUk3h3rTbkzlfYmGJJuWLc1b++Ch1Q+iIir83B7RWFZpoX2seQ3lF9g1rravEIOa
	 wd152S+t5hSfgGjJOuUdhtDhGhOy9y3CdqpTG5VDtSbh120un2BZZOI2p9pthhvdn4kkH
	 3W5me5Noj7JYzrYIjYZ8W0TX6/szsHooYBxUEpB49FpShwxYnwDPCSsBFNOjLpAPQf4fg
	 v5WgvJlKKoVH5uxzTwLpLL5QD3RnJnP3KtHXnJi0Vm0KYI+iLxcQ5JxwVLmP4+Be9z+pQ
	 +USqi/8e6a8yrdggpSQrOo6WltcLubbrR0dSqG+n6Q7ACitHi39yqNycLlofgTf8LjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUdoVyu4;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070F8606A31A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 04:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUdoVyu4
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so6368103a91.1
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 20:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098774; x=1796703574; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IuVPT0NooWLEGuhknl+hI/ACwKjNPofr7O0ohOW5PGU=;
        b=GUdoVyu4rB2+m2JemuV3Fz84lBiy4nhzHU8bDVSzzWpTzE6NhI+AfCo7sWKRn95Fk4
         NkKOBHKtCGMpR6Kl2uiq+sCVkTsd2Wr+0ZQXHlhiKC7bnM+PQGQltvcHtnGLEQ2zzeTj
         DJb3lm0IQ6UdtRolrw6HxWEC8VukPG6Q7Dz6VCycC5xTDdGm3iLTvcY/5FjHeQxPco5C
         PFbFsIjwSgRYvK9Db/sFnxq8JrK/u4z+R8/FvmySKgqC/oiFOKYKDkDuY8Dr8IaE3O9Z
         D5dTQJpzNtc+6g+/LcyDh8whMFpK9ATuMgmytYYo194pvyOtTB/a2UJw/IIR5z0OmBKW
         Fw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098774; x=1796703574;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IuVPT0NooWLEGuhknl+hI/ACwKjNPofr7O0ohOW5PGU=;
        b=Ime2hAKmnZAHBLOulSujzbC8npC6+P1pHJmmNR9EOEtntla/gNQ6/pPGo0jSR5fv7e
         2HlhrdXryPYhUK7ai819UTyeU8FnUhkzSDj1Kg/ZDbHUuHmDFaJMftGLNKIO+aQaefT1
         4zkUyDQKmu8TcQutwLpjwC5c4zzeCo9GT5E7ukAxV3vpPQ7dX+sADACB0SMXbhLWcshG
         mbwKWYrfbX/EYR5EmwM5ARwts3GMG9wd9sJGggqpGUS5tomJxiN/hiwhofhuyRkYgXe+
         aZpkr/4UY6lmXYEWzuMBSqlhuysDFkLPQbK+AOXYE9ZCTbTBl4V6XSJxz+/cfQEIP8Yt
         o3cQ==
X-Forwarded-Encrypted: i=1; AL+hErGH+VjGGCYnLo7DLtLE2KRsE6Kmd7nyZGCEkqKy2bjaCVwFo91v4U9gi4iEcuvs+hAVTQii@lists.linux.dev
X-Gm-Message-State: APuU4Z9rcjsCKaK8ztvND4cTxDa30SYbbcHEtRJxHoLsngRx022uHVI6
	LgAunNOcne2UI5/WYSgr5y6NaUeq31Al0RqbYhMpPu07/ZNHyn48YIoa
X-Gm-Gg: AZFdTZfyBCSME6AXmHkIuUb/t8xVNKuf2AlYAutMODqe1pWWn1qPI6PPQq4FeLL35mR
	9k0NYfDAXrIIsROUe9xi60/csAINc0saxhV5NRYNfCIODKah7ylYvPZ9MTi0fnKT7Oe14tP1KN3
	FPxtKbzzdZMkG3Htc6ULMX28dAh71eN6uf5lJFMCv/EUHilr50OKceJLQNR1/6ltLDyfNBFhoWn
	+6R5zTjQqKZhEbNX+EI4+i4g6RWIx9HAWxlG7e9BUOaOmjlPB3cmYXaD0pG2Eqzq0YKSrM1kW+F
	SKu7XdQwUep4KiIj7rxxi9L94OAjx3qGCr1GuJPG0c1nGmn45kdhMYKtTNQwLvr2MhuqrUiuHi1
	roq3llIwiv8nHKR9NH6jfZ+TrEmV3CIHGJUUZ8nrZp++YN9gIw4ptYdKRNfoOEg8Tqg8MtTzJeW
	kaTvtJDgCrr3Ahwb0hERkUeodf1HM1Oycr8e2ooyaIWi7NL4kYb8v7JBp6hskq6Sbcn8rBMoIbj
	SPjc1mLCpzdAkbw9cF08x9ACT+qhJ2pWsG2VvPX5HkROlS6MXKdkTxQq2lSJnjCK/PdPxuP95vB
	F/8BLjEBTkW9xXWcZA==
X-Received: by 2002:a17:90b:17cb:b0:3b1:3598:f881 with SMTP id 98e67ed59e1d1-3b41cb20b9amr37110345a91.53.1796098774245;
        Mon, 30 Nov 2026 20:19:34 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b53479b149sm21732030a91.6.2026.11.30.20.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:19:33 -0800 (PST)
Date: Tue, 1 Dec 2026 13:19:31 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: dd <zhongling0719@126.com>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
	liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH 1/6] ntfs: mark the record dirtied by a resident
 write at iomap begin
Message-ID: <aw5K0_-WbAcR09dq@hyunchul-PC02>
References: <20261125073547.154150-1-zenghongling@kylinos.cn>
 <20261125073547.154150-2-zenghongling@kylinos.cn>
 <awfxklnX3OVrMoom@hyunchul-PC02>
 <3badf580.6efb.1a217323192.Coremail.zhongling0719@126.com>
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
In-Reply-To: <3badf580.6efb.1a217323192.Coremail.zhongling0719@126.com>

On Thu, Nov 26, 2026 at 05:31:35PM +0800, dd wrote:
> 
> 
> 
> 
> At 2026-11-26 16:45:06, "Hyunchul Lee" <hyc.lee@gmail.com> wrote:
> >Hi Hongling,
> >
> >>  
> >> +	/*
> >> +	 * The record holding a resident attribute can be an extent record.
> >> +	 * Mark the record the lookup found dirty here, while the search
> >> +	 * context still points at it.  The writeout of the record cannot
> >> +	 * overtake the inline copy: it is serialized by the mrec_lock held
> >> +	 * until iomap_end.
> >> +	 */
> >> +	mark_mft_record_dirty(ctx->ntfs_ino);
> >> +
> >
> >If the write fails before the data is copied into the resident
> >attribute, the MFT record is still marked dirty and may be written back
> >even if its contents have not changed.
> >
> 
> That can happen, but it is harmless.  The mark only sets I_DIRTY_DATASYNC
> on the base vfs inode (__mark_mft_record_dirty()), and the record is
> written out by __ntfs_write_inode(), which takes the base mrec_lock
> before touching any record.  The write path holds that lock until
> iomap_end, so the writeback cannot see the record mid-copy: in the
> failed-write case it writes one record with unchanged contents, in a
> write that is already failing.  The base record already gets the same
> treatment: ntfs_write_iomap_end_resident() marks it dirty regardless of
> how much was copied.
> 
> Deferring the mark to iomap_end would have to carry the inode of the
> record there: begin releases the search context before returning, and
> iomap_end only sees the base inode.
> 
> Thanks for the review.

What I am concerned about is the writeback of an unchanged extent record
on the failure path. mark_mft_record_dirty() sets NI_Dirty before any
data has been copied.

I also think carrying the extent record inode is not difficult.
iomap_begin() can store it in iomap->private.

> 
> --
> Hongling
> >>  	a = ctx->attr;
> >>  	/* The total length of the attribute value. */
> >>  	attr_len = le32_to_cpu(a->data.resident.value_length);
> >> -- 
> >> 2.25.1
> >> 
> >
> >-- 
> >Thanks,
> >Hyunchul

-- 
Thanks,
Hyunchul
