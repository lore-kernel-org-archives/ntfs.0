Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902938;
	b=LCVUlQw0ZrfJ9a6YJdk3p6mYotRARHToWdw90hIeULWm+PcqMyUZtKKpHGwM894Yl2mq
	 9UkzZy/ubPJB7ObQIPAAf+SLBHAkNnxxtQPTOuzgZfTy09v2CRMVy7sRb/ShkCBmA6KD8
	 eeoM/s3QQEIejRMv6OlB8stgZhHniOat1lYxImUWK14uf1MEis92+csH9YHKtT1MR0yTg
	 OUSTEu8zXvRM6OJTsRfSZBY9JI0iYsLwC8WpUIrULl9uaH1yIJCSZ0+uFT34xOwvo0lj7
	 iEfSrAwqTX7cXRk8OTdgJkEPdsEAkqljgshojrk09tJj1Mqr3xGPH8dGiMUyIbFoWkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=73iSR5Zd9JB/Wne+3UkYUb/BWKYKWy3V/w3FCcdJLMQ=;
	b=eVrM1dm2fx3R9dIvrMtb3pxT8ViLKNf18/XRL6cKdN7XMX8rG5zGoHn5xpgnAajZ3D3E
	 AdL1ICyTLDG0m8IcdN6lo85SRdhR1w0dHeCzoQKz1OZaZJj+EGwu1wN60zxYUSDd6Cjee
	 CKvCaKS7fTUL1nXz5nsBnAv2bqzCt+CK1blWyRh1uxagJJEd38RRArGm5ZroEr/4CSU/2
	 gY9MmuwuoWKnRkOpE8Qe8YZirVXj+6J1WkWl2Mlruu+b075CzPNYFwFzFO40Cnj5e/7Es
	 hCpSVOAogMH1a4K0hUyu/HbuPzKyBNn0m9NiA16UfGHs4wVu4JVSKUfibqcjPzFUzSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9RdJgGJ;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B434606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 01:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B434606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9RdJgGJ
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so111661a12.0
        for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 17:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797902938; x=1798507738; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=73iSR5Zd9JB/Wne+3UkYUb/BWKYKWy3V/w3FCcdJLMQ=;
        b=y9RdJgGJqhFofsRNnljzY2fB77A4oHySx2gu97dZTJcOvmm7lCeIuXe69raK+1m0u2
         gxqXZA5ta9GlVvf72O55D/1kWjQY6EG4dhcxvWwsCW5CzlyRk/2Er3SvMliPSiFi4dZY
         kvWYLXaVWBaIGMlQhO8DTXuCkAyWp8+28vQoJpKz4+BgDlid/nsshLV7TMPGS1Wxj8wS
         OBwEiWbyWc60f0ccBD7TdFRkcDSX8EdQHbc/INpM1DkIUijvr7A6wEDjx5dU80cXhjIr
         PZdi+UdWgp2i3EovnICimVjIl86IVQbI3lKCRexx/IHbC8jxmWFIVdPvS/eAEFP7AWNg
         ek8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902938; x=1798507738;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73iSR5Zd9JB/Wne+3UkYUb/BWKYKWy3V/w3FCcdJLMQ=;
        b=1XY4NpCMrQwvyVilL1cNhdubPqlhKq2NxMfw7NDvK7Od2kOu/+OKhfKihM0J1+w5/4
         Z8PbMbBWj70x13DTn805H/N7qByHkZAGJVIGbNj/4xODGEvgWQ4msu3LfQS49E/bylq2
         5QWUQkih4RDSQq2+c2XMYGRe2lPjp+MxuYUpvhAtYLzvZDZMJ0/pkWZ0Nwu1MmegVejm
         XkuFV+v1sziLqdJmmzc5iTy6E3rGYUHJoWPpNAVOj6SynyUFj9LDKCHOetcPtAqqtXmY
         ZQ6c7kySSC2mMY8yoCPEJxO5tlNIzyTiw5DsuRPNlrBfDkNSvdSA+2JUxMefsfAW37kn
         uaSQ==
X-Forwarded-Encrypted: i=1; AL+hErF44tNa5KsKJoZjWvrJDw7OXmap5VpO5NGDeb3VoUPriKVgw/uF+mqd7ET2X4zP1vdtYoDW@lists.linux.dev
X-Gm-Message-State: AB4q+uGsQDWNmrCkwX3rIOBYyPL0HAvtEuAFxJAWLXFZ8/9rEpxmoPbT
	RmV/PwPeFEwEYr5ZfOY/yMmEhAyUCZSzJ87mVhSBQOrHzyrbHW+n0RHL
X-Gm-Gg: AZFdTZcQfiSwB1vCF+kdXWgmBfFRhrHBK12CYvpciO5mIC/6YAd1aw8pVnIfx919wHm
	PYijr0wuxSkSl+vldS5GbTL7Yq6qmCAdk107d3M35bcUnRxFpjwp/ddl9xlABZ1pQEX+wu2AgsW
	MlsO4OVmoXHXDgkhQxjSKZIllCH2xFJqHV7XAA911O0PyVcMZSyzZh8vF+Ue1jt+gxSqG72M+bR
	5PFTzkGg9tkzub7HFG+hReHtM9855e0oPFZjadj9zHPWbsASrqTPZVBPfoKoRFZAF4zYJaoafw+
	6YTCH1AR7xWbhktR42hQjsdPWblMAt9lS6dML5Vl3+4dt7eR2YI2eFtS2fKkOQF0p58b3mpzAm3
	4WWeCiv79LtEeAras1pTXJ6MVCvoJoUWw08xk2vr1YWdD9Ou1Ft5PiIyyn5jJmRJIyaZhOLQh4l
	OrI/Zx9jMrVMGiEBAUcp5lHNcLJwedWlHgYQkGclQFz+yi1HhDMgSy0Lg6tp2eSKfTimzv9i/uE
	0b9m8FF7UY4DucHpTSGmJeFafkrqFHhWXgyXseLcBN6ClYX8UfWYnw9mytpnJC2Jjydnlezbqsz
	u1869mEjufjXef59FoHg7na2+nxDEfSgu2nEilzado2HRewrRVaJEo6E/a95W9whAO9pThp6LeA
	Y45Se
X-Received: by 2002:a05:6a20:3d1d:b0:42e:cbae:856c with SMTP id adf61e73a8af0-430dd51e47amr424874637.32.1797902937501;
        Mon, 21 Dec 2026 17:28:57 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a24bsm6969288a12.5.2026.12.21.17.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:28:56 -0800 (PST)
Date: Tue, 22 Dec 2026 10:28:54 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Rich V <rich.varone271@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
Message-ID: <aynQX_LQZIH3EqfF@hyunchul-PC01>
References: <20261213025856.1980788-1-rich.varone271@gmail.com>
 <ax-Lnuo15od1ZhmW@hyunchul-PC01>
 <CAHmmf9jAu36gLXsyOTBeP9Sk0dDMXTnyy+gEXJ0CbVMNh96q5Q@mail.gmail.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHmmf9jAu36gLXsyOTBeP9Sk0dDMXTnyy+gEXJ0CbVMNh96q5Q@mail.gmail.com>

Hi Richard,

On Fri, Dec 18, 2026 at 12:05:58AM -0500, Rich V wrote:
> On Mon, Dec 14, 2026 at 03:24:30PM +0900, Hyunchul Lee wrote:
> > Have you run Windows chkdsk? If so, could you share the chkdsk or
> > Windows event logs?
> 
> Hi Hyunchul,
> 
> Yes. On 2026-12-14 I ran a read-only chkdsk on the same C: volume,
> then let autochk repair it at the next boot. Both found a volume
> bitmap error (autochk also cleaned up two unrelated records), and
> neither said anything about link counts or the six records I decoded.
> 
> When I read those six records again on 2026-12-15, their link counts
> matched their number of $FILE_NAME attributes. Five of them were last
> changed during a Windows cumulative update, before autochk ran, so I
> cannot tell which one changed them.

Thanks for sharing th logs.

Given that the volume had some inconsistencies and the link counts now
match the number of $FILE_NAME attributes, I think we should treat
this mismatch as a filesystem inconsistency and leave the repair to
fsck.

As you mentioned in the commit message, lowering the link count could
cause the file's data to be freed while a directory entry still
reference it.

What do you think about keeping the existing check in the kernel and
handling the repair in ntfsprogs-plus instead?

--
Thanks,
Hyunchul Lee
