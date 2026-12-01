Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160208;
	b=hQlDO4/5jGAm6qAd0ll/MHaEPz2AbgLWyYJA0ESy4ZRq3Ij2RI92GF2ZrecuM6cR10fK
	 nxHaW4JFy3t5ipP+gq5qHoxsw+0s4xqUr5XIpkWj1O9FdlwIWuT/j1NUDqa5knDYR7OPz
	 qIScasiOSlxukOXd/URLGDikcRd4dbsAUiwxWgNwSv9RDCjWWtOFBVi7sSBq9KYxWDMks
	 vlU5j1nTlZzR6xispkA3ryaFLn5hn2lvYaa4RXDiZPPh3nYd00xracUdJsyQvkhZPIy9m
	 S1v33eIdmX1ugam2fIYCtKeV2ypA/mvPWM4VpkUQTDdGfcbyv1jWScLvzSrpecY4dzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
	b=CYFNbrnwGhR1tBY1sT4a9wsA/UrvN/s3IumKTUbLTwBWcDykc6WUdf9e/PLKcXMiS4yu
	 fVTZL1DptFi4j5xtJg8HwRVRBfa/4OSf5nAhy5IWH6EJ65RGVEwC+x/oFnNT1GPxjzdEk
	 zMXkc3WE6cQWEizuaQE9tnMgwbSvYx+xLdJ5XRdFCfnHt0RqrvQAIcpiQ2HGhCFEshzUG
	 u3b2o9vaCV35pBs3PVmxjQ/w/jWa/AvNRCk/AeLTpxrdjkuMfkPLrSE4JoDgRuAqu7ufA
	 BO1BvEjQJUcdB5EI+eZNHt042NyHUwA9kUXtBsvZe1n1/1zz1DrWuMH28f91IVbKAHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzwxUDx0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24865606A32D
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 21:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24865606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzwxUDx0
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1882833466b.3
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 13:23:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160206; cv=none;
        d=google.com; s=arc-20260327;
        b=ITV+wIBZuMCq/XYOexrrnRQSVjluPCYUV7pmLnjyw9k9nmTFB+3rIyNyhogPONWKKl
         GqC8r6mptAmrJ0Qh2d9k2BTRSOa4WsNFAL/Yd3umPpefV/JDdjVKI0+Hs0mbbfLZ8Mtq
         cddyOMsYYmZ1OB2a+XMINruZN3hXG9FvoPl3j1h9wIJkPsyxca/H+avkcxkA+GtZu8GQ
         bCq+Mhkqv2NE4mT0m+2QpErhN6VyK599nh11S74eAd8q8ddbsHzUsyhCal8W+BP77kKu
         Cl51zDcIz6HlQOCjvE8C91uHxvABqCN4Pe/9F2Z8tT4dB+lW7cWg+EEuwgsOnaBtRxoZ
         RAQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        fh=NxW8HCMClPxTMbmPlqyqR6YiSGwlzWCg3iL/G4yu2Fg=;
        b=RfQp8RMQtwcptA93exHSsrGsL57n/u+kKHmOWSOb+6N6OK+TGma4CxAkmSRJChizQY
         Hwfod2Fwwy9EbqTo1uA+AEoBKZPIPFVRw2GHXj3vd+iyoo8InzQpygO00dzDEqKeCctX
         HHmDFaWjEj2pKD4OO8WjWWeqenNxQeU8vDBfqib9QxN1w6aEjm2PLanOB9Mlt4W9uMNR
         ZIYuY1suzcTCkQKlJJ8h97zxbm9JUPwtQyLba5bHkwFDM7Lv95vu0QxXK8WWITQ/EopW
         drX+Kb+HpHCS0QBZnxZtIcutGsVEy0AvlxLGrJVjx0jQajipgyEOJDeSaGUnVNj0wRxV
         WynQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160206; x=1796765006; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=IzwxUDx0DH/VyQ9dYVsBwSM7Gq2hzZ4AaZTYVyt2kY7kZStO8Wcr6Z1T1r25QsJ3yc
         3ISUIdUvpvAr+3+3y1nvvDj4NrTfX6EGlUGtUCR6VESSIZanz1FzqZLyaBOeI3Uk7X/K
         Zob7Eo+yLwGBbSOHk9o3qkGHHUNnTEc4NMs+ypQHna58fqK85rmW02ova9j5ljrvcPS3
         unkKRLLL3baxLOqjQTjTB/frq8m8u5WYEjkagCdtKxsK4u3YDajoQYbtCFK4dwl685wx
         VtxRkWQDspLays0gO0OGUywcpTbQXx6GrphALI0qk8vwwOha55VsQu/ZKWKnklllH3Lj
         Qq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160206; x=1796765006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=jjmsLWVop5N5+lVZ2FNG4TOoIX77ss1wb5NdiWpNRTZnQB7XfCqVxJaE8JC8IrzgKV
         qfg2jUVymU+cLkt6cMfvqnagIyNvuTV00pWOaB+WwrYCqL/UtZAJJzr+bS9afQhvXdZs
         fh4P4OtKeu8BJPJaghaFuJpRvl8IGzrw3jNDaOY4UiJIFxHxmUnMDxZEM9LQ0wo4B61P
         dlJjLS5/eKEraS/OuemSQE5C0zpv1WW24+yEFuazjpuviWNV0Z1ykF3VPNc/WwQM+nKQ
         tI4sFpnIs4PMB1pmDNH3I50OtyeeO+FUqf1zE5KevIPhIl1pjFdN96oOY0S+haHsUJRY
         AE+A==
X-Forwarded-Encrypted: i=1; AL+hErHGAo8HkBe0U9EcrOrfwB7LCMo3LLi0lb+AcNMSeS+4qNSPsBlIJNJ+K37tb3n7PodSMPZo@lists.linux.dev
X-Gm-Message-State: APuU4Z+3SYN2q4TuX6DmgwpE8ZKGe8uOahVPKxriO/gGy43cflxyau+/
	Bfin7zLno8bMUvvERAM0QDfWu6ZO3tF4zk6LjsbeAGbe+jNEccMQRie81vJL7gfCvMLDROtYcRg
	l8NjkTp46uOoZaPRo7pxhK+PXjmc3bFY=
X-Gm-Gg: AZFdTZcMingLtCy3Aa3AYiRpU6Dqftxc3zVkvb126PEwuB+sg3hOGHdQO9x9cKAQTfJ
	gV4Ke7TZ5vClHzM0PoDtsaAnwdMNi7aNFCOrEKAM3l6hYxvGZp+mg6jVq5FlPr1KdCYL5gahwf9
	Qs5sfH0viZAR3gTcTe/1dYz6gjNi0yXrrRGthOjLqQZ797fK0YNLuB0ZMBO0KDnAkbYxZbuwrus
	bTGK5X5iKXr+YoXjjrDbjs0M2NlKFcM2I2vzn/jYuoA1UV0fSza62UZ57hYWfDDP/pYZ/9CvB/s
	iqUy7mSccz2+0tQO151sF5snJ5nI6GVacVV0AJ2akZjMhP8WFzQ8vnUz6dozgTzadLVW7ZrDKsQ
	ps0z5vOJlDGEBWOrd6LX6E+upSg9xpI4ylqO1xx4Y/V9KycDfMtdE+Nsczl7UgGj/UBXucJwpFP
	fJjFzJU/9ma+tafNw=
X-Received: by 2002:a17:906:9f91:b0:c51:d157:a7f7 with SMTP id
 a640c23a62f3a-c51d157a8bdmr1357398466b.35.1796160206295; Tue, 01 Dec 2026
 13:23:26 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <20261201204328.30892-1-lauri.gates@gmail.com>
In-Reply-To: <20261201204328.30892-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 22:23:13 +0100
X-Gm-Features: Aa3M54p-3eWUgJIymu7fsVbYxHWkXNqNLUtOSx2i1LF3T57U_nNCQmSnvI8-Ub4
Message-ID: <CAOQ4uxhoUrfo+3pXk5c5aAEuCLC3HQ-Ca73FQa9r1Nir5YtNyg@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> > However, a filesystem can only report a new flag after it has opted
> > into masks, so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
>
> For writable flags the freeze rule may hold if a filesystem can set
> has_masks without first giving every FS_*_FL flag an xflag. The
> FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
> FS_IOC_SETFLAGS call that changes a flag with no xflag
> (DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
> read-modify-write request it got before masks. Every other set call
> becomes a masked request, as in v3. With the fallback, ocfs2 sets
> has_masks with only its five xflags, and all six of its other
> FS_IOC_SETFLAGS flags still set and clear.
>
> A new writable flag then needs only the masked ->fileattr_set() of each
> filesystem that adds it. That filesystem sees which flags the caller
> named, so it can tell a change from a bit the VFS carried over, which a
> get_only_masks filesystem, fed read-modify-write requests, cannot.
>
> My last mail said get_only_masks lets the may-share series drop the
> fallback. For read-only flags it does; for writable ones the fallback
> still seems needed. Could v4 take the fallback alongside get_only_masks?
> On top of your diff its condition becomes
> "fs_has_masks && !(...)" in fileattr_set_convert().
>
> With both applied and ocfs2 setting has_masks, not get_only_masks, all
> my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
> the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
> your diff (zero rw_mask returning -EINVAL as in your tree), the
> mask_to_rmw line from my last mail, the fallback and the rest of the
> may-share series; x86_64 under QEMU.
>

Not happy to do that now.
This complicates the API contract and works against the end goal
of converting modern filesystems to use only one API flavor.
If we do that I think filesystems will need to declare which flavors
they support (has_masks, has_flags).

We can reconsider that later if the need arises to add a rw xflag
for a filesystem (BTIME?) which has many _FL flags and we decide
it is not worth it to convert them all to xflags.

For now, if the needs of MAYSHARE flag are met I say leave it be.

Thanks,
Amir.
