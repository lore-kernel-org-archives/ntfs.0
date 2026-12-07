Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684336;
	b=nOiRVzTfHTbWsRpVlv+cqJpUmx+Qx6faJmrjPKd7++yXo1Me0WQ1JN7OdaTKKM7njBV+
	 6ew2QVkLRwqDZXARUpJd+dPmqx/+h4baBtd9X9YkmZ86ulSFag+J/dL/HINruhlNvXscw
	 iIzZWsju9TOpAdLQW3/QWzWqJdbbzfNLN347DQc0Z/usT4q4s6AJTA1/a5wW/LzBT6xx0
	 +Oi1p+HF0ew+Cxr+hgvC3t/QBicp1f9sFxjaySAZ7UnDvytswyH1esVtPT43JYiz45din
	 IdohjoEp1N0ljDz+nM8p5nKp2JTwNp6jnJBLcydSRFmQ8aN7mkR7XR2cxveDW8wf8lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
	b=r7yMRxrYCxICbfWWAbwCh9KPUo9N2XKDHEXtaW8ZUsZMVr21PDcGrToQ9xB9x5CGlz8P
	 ot0Mj2E0Ovax2mDnd7SOXQFGXZwBprJFAGQz87DUuS6vTrRwowvL0LwuuLjyul62Jx5m5
	 VU9TP9qofb549oSCk8WrcGY+SUO6d6uSONgu1U4ozQ1d4SJ+leJ5WEGk+DERzFlXP5zp+
	 BoX3wcKlqZcjaQFILrS0/6hEKOKnSyIxa9CKkE7XaH1FLzxhxnFMF594mCEEkTOzni5tp
	 o4gA1wVEL4l2ns3xF7ddP+5/9mgNNvDLe7fTkUv6WFS+sY7IXEWluNel/Hbd3MEajtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spRQxB3Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64692606A336
	for <ntfs@lists.linux.dev>; Mon,  7 Dec 2026 22:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64692606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spRQxB3Y
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso4861638a12.3
        for <ntfs@lists.linux.dev>; Mon, 07 Dec 2026 14:58:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684335; cv=none;
        d=google.com; s=arc-20260327;
        b=AmRtIAse82dpuGuDnMT4RSWWelPV57Tya3TOpekXcYb9m/aAZIiMif7l3eow4xnvk+
         k+wB3oy3ec31V/5rcIfU3ZhkCj8aE9k4AHpXOrKvJkBozHIqWn73/gN3TrVPnG6pJdM4
         QUNkn2Y+kIt8CsYzT5e4vgp5tf/Wr5ihoOyImTl/mf6x5oqlI3TeKxu57GCESjuoqsKA
         QoIWzeOIY7Acauh1qurFKOXYs4GDHu9y7R03zb6HTjeohM5zodlYQjMli7h9E9S1Dyfa
         DJ3+9P3rqe/x6/v5S4NjQnoGyoCgHBl6SF7h4uwYLUFEr8PObuCndl0kgo3Za93bea+E
         Fr5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        fh=HA6rWPCBOZVBK5CtkyF4w0DfTXpogvRYjAOjPNC2LPA=;
        b=qoeUUXHjPNeJjI3g60HgfyY3p3Vd+xaBfdOMmoirVmR2PEtyojtVNWAvB1Vbmj3CbT
         NbMfvUXrcFIVO7HG+kZ2xY7JGhh9vXw9od6tNZSLqSbLaDxPSQzsSRAVZuSb1pAG7nKW
         54UOxHJJrif4le61OSER41vuz5qiss02HJTHeiJSo6MSU35aCR8TySSQTiCNyWRPQoVg
         H9OdLeq3WZzmNouDNBs0AVXOd8yHebMkVLqCg/EWEFNtDyuOk90VMccH93B7fWhLZARJ
         T1yHoJbY5Jw362g7XanrMVolBkApKHFVYw3mFN76fiXXGMLc8Ug/Hlp9apQj0+auf/C6
         FA7A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684335; x=1797289135; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=spRQxB3Y/3Vp6gfJtUlK+5isrJOlPZdbzECJOtdg6+RXBHXShnDjUbuJTiMS0MNjML
         gztjQSV1L0RnBfYEmUR+6qWaoeanNUnpGKFCy05z0UKTNyOxh5zbhfLYGSzeGt/eUoRE
         aR3nLBucYoeazEPuXjqA+q4H0P1saVcPeAY8mHEHe1rJv8XshWrnSqrk6TfaM2lQPma6
         w2aoO1mW3rxZnVIvLQ0I7HVQ4LKoA6cCIBvCi6zQbVMTq4AancbCjX/jXtaLEjzsuvYc
         DMSd2H/LK6Zo53dhqua/RMOjR30Po8gX1ES2FWuDo43EKx1saPLSk7vC/5CZHiSVyuAD
         J3fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684335; x=1797289135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=WJlh1jRTctPUBC6EbYyPNlPDl+zd4y/ipLQJeKbdsevaT3GBsISJYnD6SmDVqNCFBO
         vnQEszgUrJsY7kYI0n+a4qlJVYYHl3qbqsfX3f1SD0l2kNC7nQgOSYDJ7Cc0KFieESns
         iojUwwCgzNeltRRLYVdsroz0b6IAWCr7xxTswKejaX5284fJ3W8KnDM8/gxQeXKJfmTC
         8w1VJPSIFM1zM/kFVFwVg8C8ANSNJhQQurn0EMV3zZs7bGSaw7pSo+Pedp7fyxFb10PZ
         nqOHUGIFI+gTtYJTOSO/8awNlUDOjk6HLzeP4/rcEPdpha8AExLZNvPbDdrAEHmuzSjc
         G3Iw==
X-Forwarded-Encrypted: i=1; AL+hErEGTp8AwGnPyH9YBI8d9tCdvMPbljnVR4jJ5J/QvGC5kWvG+4hd2+UKqEbvKxtoem5pr1hx@lists.linux.dev
X-Gm-Message-State: AB4q+uF1My3LVWtKqUQNXqJHtBRwyzJAqXgDZKSPfodNWc8DEoyyIjv6
	/HKz3dxv4sAYRUWqBcnyuiUi6u3pStSwAfNGdv7HyR4y93psIWIjMatu7PFtV8AwuqVSM3QqDwM
	G42OVtbkUYjCceAyEbyuLzqnZ9KcKIe8=
X-Gm-Gg: AZFdTZfpTYrQPn8+IGH0xnEMd7yLQaQ/SJiDwOr+pyggqfZPJc1DED3mskHRZOIwf+Y
	LltLD6gkDa8McpG2v7INfBmy/Hl53EvR1p1SLElxUDmaw8/rNkSFpwRFTmQqqa6vx1EjfesA6xH
	uimD2Yhx2HexxPBmVbhUWdW/xNFL520bVwRFzMRBjkTWG5D9LtBh7orRCVqoQJYVK+29k1J+xyh
	F1uzw95ommCTbVaYYEQalBLjG0++RzyJ4dyqdauiQbLR5k856LC8yy/+CNCjZXXarYpFuQl21Wx
	+TUJb44bEnUG0vs92cajTaAi/ZQWV2R+f6++8slD6eKM3+xmZF48A9o9zCTtEzm77X/xXONvI4e
	gEeUA3fTc7iGwRsBeXoo1MlHS8KdRlCCBW/kGHnPgLobWJSjt3oFV4Xr8Ax4/JW5LGyPKfA==
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr6830383a12.38.1796684334319; Mon, 07 Dec 2026
 14:58:54 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 23:58:42 +0100
X-Gm-Features: Aa3M54oANVqKwkJCPLy1rTUUK1Zn1a76EnfhQKuevBh3L_Rik8WHgOTuqjOSVwQ
Message-ID: <CAOQ4uxhUFZXKFn+OY6m__D9_dMxpW3Wn25Zh3Anp_4673ar0fw@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: Eric Biggers <ebiggers@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, "Theodore Y . Ts'o" <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Andrey Albershteyn <aalbersh@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> > _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?

It is not really "another" way, it's more like a different API revision.

We created the fileattr vfs api and later the syscalls for standardization =
of
features that different file systems used in various different ways.
This is one more step in that journey and it came from a need that
could not be catered with the existing API.

Thanks,
Amir.
