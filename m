Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918161;
	b=IrIcLBwmBURlxv4BNIZxjhZUsXUO9zPl4eIrb67+vfZ7Ms3OkCUl2W3LzDi3v+sJ74F9
	 j8TIBn6WNvSE69mCdy77vz3SqCxXb5Tf6R+oQGi0R/LGByG+srRHkdeamnSSB/qOeZy2v
	 XX0xvqN9OikzHdAKG+yLjX4qbvsx6q6mNcQ3paCrzv7I9C9thz1NG2tWjXQhj7aIbiPND
	 ZJIaspLEGU2wkrUu4aeNfUNAcf4hD9+B/JjRx8mSQqljs5oGtJikIeiR0UjMfTlwR5i7w
	 Q5Dj7hMLRCxnyMo8JSILJ0uUa1hCIWTZQBmS0prOUIkUKG7DyqYELIqe5Zjvm1hO8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=WGH+wGnUr0iPwCyDFePrGVqsJVu88UWJPEwZl6YKark=;
	b=hNuKYHK+tilUpWy4FPBFrnUek3VjLukwbyndCbJ2QWjKRARAl0gn+pj8Vx3ULM+gA2V6
	 LsDyAqnezFE7w2SCUekV3DTQ8ol1uq8Qp7qeM7afn2aFziOguJYE44cFTsbrm05/biAoq
	 skIZ3hI4VsQqPYrSdrT6/cL0V9b/mxQmWQkFgiOBxbnc7Z/8HMotsPHKlMGepE5kWn5d+
	 hpSnwt13nTlUNyqLVWl45VKYP5c65w6BXqRYB0LljZO2mptAT9+yQ1LagDb+P1a0rqQSj
	 ZCxgXw95P9i631bk/gsCKddM59JdDH3sPctDruxVSlGIsvqlJuyrAuBTSxutoFzyYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTwsKClU;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9996606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 05:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9996606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTwsKClU
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b877050391so243100a91.0
        for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 21:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797918160; x=1798522960; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGH+wGnUr0iPwCyDFePrGVqsJVu88UWJPEwZl6YKark=;
        b=pTwsKClUxWbFS7yeeKJJrqwVk8/a95L1+TdjeVd/9ZB0cFSEOnop2Fv7u71poWSiav
         arbdmFo+/KIRHdqLs57ouxQaaE4Vm+mXVIq5Rt4k0Vtio9X8lo4xML1pek+bVZiS/eMK
         X9dl5JxqIcrpdtSImMByyjWTuJlIA3ifmKCQvZEU10WxuJ6Ci/XsMcP5u01szBGLQkLP
         /q5SGYikLnXc00XYZ3aazNp8jlkFG7vlgrimYs9CBSmjIP+sPraodBbphhzS6iLi+gLz
         uiwoFRsEV/ABRm7Wn1JA+siRMZfzBQL9ecO773KOJKUBM8LbIvuQ7RJml4r80sH5lOi2
         pUrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918160; x=1798522960;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WGH+wGnUr0iPwCyDFePrGVqsJVu88UWJPEwZl6YKark=;
        b=ts4EVmqzBFZIzeRhf3hdJ24kFZm0jPabzj+zKUiyT6kDg06EHY7oSQ1OpiwAwAiuTc
         694BApXl+uonjCuj6MWfZdstwA2VmJPkSGMo28j8qJ+fEOK/9KzFa5AWBBw+58cW0z7K
         47avO9kGlhk3Of3YFRIZiIMz9VbAsU5f/BKNn3aBCsKSxnSHZ04wbohNQa9ZVcPCHSkx
         Cnb6NUpDIlJ1ZxA8mQa55qjcT1/fzz3xfUQt60M8WeNla291aJHvSaREayPYtAcoxMpQ
         IXVmVH/tMcgiqFUbj+cFNw5yn1L0m9ZQTVNB//hXx7RZMsArnCmrKlO1aSAgtpJMb/UY
         t8MQ==
X-Forwarded-Encrypted: i=1; AL+hErE2W47PwRNVhs5NV8Iyhc+9tC8UPDWv1t39G/A12EEh+HMt0q7F/mzOtZZEFs+N2E5Dy7Io@lists.linux.dev
X-Gm-Message-State: AB4q+uG7GWiCaowKaBszdHLU8efR3s0td3lj9o06eFGSnH+Ha2jAmM2V
	T3o9hVGuaL4GjizK3TGJonGzkLnq5OhLqG93TKHGgv8TiKOJTQyVuwb2
X-Gm-Gg: AZFdTZeclURJzIqIpo6vFCbHj2CYCuqqts/gHx/bE7XMW7AxFAXk6KhOqIbcQ1viAj1
	ZB4IhSaA8+ASRVpZkoQOVWOjKD96OPrDAg7gGK47UkqjdBrbt4j92pItNYqgZsrjgfvooM3vFVp
	jUuWcsG+2qdUUgkrWtzhdO6/S+6zl1nBUSgY+BRLg4D53kA+sEKr0TlBU6xAV6m+jb2h48QbPZI
	Z1TSkXTo3zQenviGwdS305N87/Xic7FCSGOGu78+Sr9Kop/FwDk+rOBbyuiQiiYT9NJzhB5iXft
	iUm4WJtfeJPaidrCiAPX6BGB1iXLpMPMKFNyB2DAuAd23TjPGS8Wxg5yWBeXDWXyLv3GZu6Nz1n
	OEcHycNi6HcwVE8liDWimHmv/aCizWu5iTCpcvtzbqISu0nptAXf3zLCjwNY6J25kqJrPQsTTLR
	kkzvto/yPrAy0MDbY9ds09s7SjlxP9qSsl+0v3Ml3VN3zRBSCKGkE8v+zUZCBnXrYeLBWCKkfu5
	vR0CfE+IowRHO1maYEUZjk4t61FT8tBBj6iLO2erYQ1nXZ8k+tiXdwA1oEsp57b2B412dKl4lv1
	hI6yDSZZUI/xeKAbqsK7E3V9PEGPEAuxQGG5hIDi8TXHnoURMl6gx6gL+iHf1v6oe5snuE/UafC
	lpwWr
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr646465a91.23.1797918159799;
        Mon, 21 Dec 2026 21:42:39 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm15068648a91.0.2026.12.21.21.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:42:39 -0800 (PST)
Date: Tue, 22 Dec 2026 14:42:36 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Rich V <rich.varone271@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
Message-ID: <ayoNzHW6jXjBknwp@hyunchul-PC01>
References: <20261213025856.1980788-1-rich.varone271@gmail.com>
 <ax-Lnuo15od1ZhmW@hyunchul-PC01>
 <CAHmmf9jAu36gLXsyOTBeP9Sk0dDMXTnyy+gEXJ0CbVMNh96q5Q@mail.gmail.com>
 <aynQX_LQZIH3EqfF@hyunchul-PC01>
 <CAHmmf9jkJjacHrzNDG8R3f1aZdY_rqrbjTycjrqJYOnh0WRHGw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHmmf9jkJjacHrzNDG8R3f1aZdY_rqrbjTycjrqJYOnh0WRHGw@mail.gmail.com>

On Mon, Dec 21, 2026 at 08:47:14PM -0500, Rich V wrote:
> Hi Hyunchul,
> 
> I agree that the repair belongs in fsck, and that the kernel should
> not lower the link count.
> 
> My one concern is reading. With the existing check these files cannot
> be opened at all, and with errors=remount-ro the volume turns
> read-only. They could be opened before commit 43d83fe1c083. On my
> volume it was 179 of 5,000 sampled files, and chkdsk did not mention
> them.
> 
I understand your concern.

The commit extended the link count validation to all user inodes. I think
we first need to determine whether this validation is too strict.

> Would you accept a patch that leaves the link count alone, warns, and
> still allows such a file to be read, but refuses to unlink or rename
> it until fsck has repaired it?

I am concerned that making only the affected files read-only on a
read-write mount could be more confusing to users.

I think it would be better to test how Windows handle these files
while the link count mismatch is still present.

> 
> If you prefer to keep the check as it is, that is fine with me, and
> please drop this patch.
> 
> Thanks,
> Richard
> 
> On Mon, Dec 21, 2026 at 8:28 PM Hyunchul Lee <hyc.lee@gmail.com> wrote:
> >
> > Hi Richard,
> >
> > On Fri, Dec 18, 2026 at 12:05:58AM -0500, Rich V wrote:
> > > On Mon, Dec 14, 2026 at 03:24:30PM +0900, Hyunchul Lee wrote:
> > > > Have you run Windows chkdsk? If so, could you share the chkdsk or
> > > > Windows event logs?
> > >
> > > Hi Hyunchul,
> > >
> > > Yes. On 2026-12-14 I ran a read-only chkdsk on the same C: volume,
> > > then let autochk repair it at the next boot. Both found a volume
> > > bitmap error (autochk also cleaned up two unrelated records), and
> > > neither said anything about link counts or the six records I decoded.
> > >
> > > When I read those six records again on 2026-12-15, their link counts
> > > matched their number of $FILE_NAME attributes. Five of them were last
> > > changed during a Windows cumulative update, before autochk ran, so I
> > > cannot tell which one changed them.
> >
> > Thanks for sharing th logs.
> >
> > Given that the volume had some inconsistencies and the link counts now
> > match the number of $FILE_NAME attributes, I think we should treat
> > this mismatch as a filesystem inconsistency and leave the repair to
> > fsck.
> >
> > As you mentioned in the commit message, lowering the link count could
> > cause the file's data to be freed while a directory entry still
> > reference it.
> >
> > What do you think about keeping the existing check in the kernel and
> > handling the repair in ntfsprogs-plus instead?
> >
> > --
> > Thanks,
> > Hyunchul Lee
--
Thanks,
Hyunchul Lee
