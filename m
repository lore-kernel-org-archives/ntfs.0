Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566354;
	b=2id0NrreSMAGDPwS0gIIt5SGx3mGKVK1lOvXypv+xzjg5i4rjZUMNzobfTU1ua0yaRqP
	 e4oShDOnJc5HVMY/Fa/FmcFTlCXk0kKBskjl4vevx1V14eLV7HFL4/qHnKNAdnDRP1Ixk
	 b1juLFjfPkZ3SGxRsjrM4oB7N36mnEU93gZtXUXh1O9xwXgFMSq5w9MhP5WQfy904w0Nl
	 8Uk0oqjxCne8t/dc4Hq69/tO7c+XnW2T1NxnAH2aw9Uu1IKlmjO3RT7pk+oWTRYfLundD
	 9DsSx3CCRM0WLHwsH5moB3PckiKgS7TE5c52R7VYqMeP5Z6g/7btHaV6bbn5e/c0dTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
	b=sYZXpDs7CfCfvZ0wZj9bWGPfDiWfeK7kOPDOtWD4mmcRKF7aAYlHyMdG5+2TtQQToy+O
	 MDjtZ3HDygLIzgVhYmysm1opOI0gMYMoB/tCKJeU5YVXXn+UjlXGqilH/pyGx0O/9G1P+
	 0u4YE18GKQQQx0H7Gcf/O7g0eCJzXDlMpJVa0liwXOMZ1UxD6VKzgPY9GnJKoHgCl2o1k
	 gFNazOTGONLiCdxFZkAGeDnYgULJ/BmOPZd9TKSsXCI9eSTgYXne9md0rjhFZu2hM1Tib
	 8AHXkDBUJHKy6Yv+hTKKDNglonzELocAJGydJbaxiUTPALEyhQYJBunZWtbVc/62CBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhbDIAOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4979E606A684
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4979E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhbDIAOw
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3379955a12.2
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 06:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566352; cv=none;
        d=google.com; s=arc-20260327;
        b=MBEQfC2ZpJeZXzhG2ltHdb+pA2hKiGPvyGR6LmJyVQx9xeaztExA54aGeFQ7VsA0uc
         mzRO4bPc29nhg+SbWy3qyxoqJfsjiFcjM3g/9/RjlwJ6jtGGwM9qrWpp/urEqFIrf3RC
         YHXDJxugpPbeR9yZ3DNyanVV3uoIi4OjJOE2eH+fi4kPpcbg1NJ2uJA+L6I2FE343hFR
         9eS+7DwrirP5H9aP/h3McCg4bqkkZ2fnhQrkTy8opcJnmc0fBJP9TYKgEaiGMLu9ui2C
         Tf1abTZQiWNZ0mEcgoptSBbEv/aBSrwaLApdLeGmm/QrVeVa0F5BHVEcxMzIFjnpL8QZ
         XNPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        fh=DhPM/8iskIq10llJRleL9BnSGSRCfukev/HgSJvXqQA=;
        b=UkATKa/IXNTbPvwa5VV5tI6yPBAs3AOke0UIhRUt3kvrefj6XjSRmopgQgNuicBxrs
         /YhdfnftCvNENaHYzrGhldXBUohTK3Mhmxcgv/ns0Gnp+lpvy1Sd+bACJ1IZdglFGuDE
         4OIxZVDFXQLA8EXblENPrTlJCC/xsysoa5iuLY0vBHWs5QkrXaCy5jBpeE5gq6KO5mXu
         OWF1MQvlxhAXQ0JnDpEkSdGhrvJoXVb4+dxdReaXcWXNYrfQ/Quw3TsG7B0cAzVMENNU
         BqwMszpQ6FzTBoH7Qy3E/K9Rk2d5HboeSxu/ZqJoUOJmvPmSvF2IgaY9OgbNhSPAx4Vn
         KvfQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566352; x=1797171152; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=JhbDIAOwC+YWT+srqdI/GxIPa3T6oYsZNGe03JFKohDAdEvbw/RuW3dJkcMeO+kaQP
         WBE8AGxb8bRAaSNJxJiQhHqOdlzk2HnYc5YMSL7HG3QXxZLVYgM7sB4gm/PIpyZbPBQu
         sotsdKxHtHA9EvaZaZ2uQWBw3uZDHWvHNeuMqLvVR6+aDCtNGoktkF2WSuey8rGtcUaG
         6YMUDmLlRWmTDn7iW4DZjo57vQUhYBqaMM1GbQXdrCmp9WAOYWwivtFCQx7hhEYTHwKb
         YhcLtep8fLmLNzF5mQ3Z3CT0Aq12O/OnRN4NHdDSPn/GoU+J9dbvNzG9p1mbdWQnS9JL
         BAfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566352; x=1797171152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=tbbOtxCGsMhtxjIS/LMJTVQV1TmhLvtzRD1mN8+aNufVLEyOdDTN8pvZckC+ONS2jX
         Dgdf6wDoFgqDdICqPbUG4PS5GJcajskglOOKofHEev/u4a8UZ1lsrJ+x2jnzeduaIYgL
         O1wxXDnO9QkHcdPVslLbqYUeeRflWAPj0MvdOuR6fLqkAI2jO2AwHHEtI3i5g7+Bh5Dw
         h4zldVFyX2sa8394E3Vvb55HVphktKsdG4Y3tUDWQ2Q65nfupUyABZSQdqqaq2f91X8u
         /oAs3JPriXwEWxyGfXLEq0fagnQpNSzuSSlFCwxsufZa7sudE1c8bea9350ct9mGqdr1
         H72w==
X-Forwarded-Encrypted: i=1; AL+hErH/9Y4QwYx4AjQF7x9yfS0E0Nl1xgqTiquOQK/7JdPtZvGVdomm+4nrAZz+8uCzC96DxMWb@lists.linux.dev
X-Gm-Message-State: AB4q+uF8zgR4OQcvWHhw2HVE6hdQl29vkXVNKy8Wjn7aQw+gx/20dKL5
	GUcx8xvRjyfGFgghXxubbsz1YeJQ5uu4ipf/skMADoXLQ21rwQt/U24de+QjPH7jENbtUtrvNtJ
	HpPHoCLbWGY1I7xU+gf/9pIePY0zH0zs=
X-Gm-Gg: AZFdTZcGc7u2U4m3ga1eGhpNT7zUDFT/lH2GC3ogPKtiX9KvFqlV4xOyitpXlw6+TrB
	A4DPwpzH+cxFgiejA/TzXLQXfWofq18s5HpW05wSWiQNTJX8opEedKQWW0WrTF0rG02rc7tmoom
	TCqvkannDOOy1PAa2ngggTd7FkA2sjK0SoxP8ZAffvlJtQ+ifVHxPgVEMW8dWTyolNz1rU+c6jj
	oC5nbWwfAvSYcjHLkU1WyDQwdJGaJxQWuLrtfWntlLarH2RMfREyZ7AYB+pAAuyQRMi7o1N9xu9
	PwNdBAhtJ0lKKTjOWfTRyCDMoH/c4LhaE6iZLl7vI9GCf8h70dGOGFJt8eK+aOjilrpjwGNNy4N
	cYfuJtQ1jIIXunnxMs0D8hoDCkyalPLKh7WHlIE2uOaIveMscJKevq1ubI8R5SuyGZANYzw==
X-Received: by 2002:a05:6402:5106:b0:6bc:a422:fab7 with SMTP id
 4fb4d7f45d1cf-6bcc2261149mr4206561a12.44.1796566351450; Sun, 06 Dec 2026
 06:12:31 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com> <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
In-Reply-To: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:12:20 +0100
X-Gm-Features: Aa3M54qyRNUZABNDLrpk3jsv0g9mmplawpbwNmXD_vNlQeJtobBn31tpqmrL0ZM
Message-ID: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >
> > fs: add initial implementation of xflags masks to fileattr API
> >
> > "initial implementation" is too vague, this patch implements
> > the vfs parts of the fileattr mask api so just say so
> >
> >> Add read-write and read-only masks to the fileattr API to let
> >
> > to the vfs fileattr API, to avoid ambiguity
> >
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_xf=
lags;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the=
n
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead and the value is 0, this informs the kernel to unset/clear
> >>     that value (if the value field is non-zero it should get rejected
> >>     with -EINVAL).
> >>
> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mask=
s
> >> selectors to struct file_kattr, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> To eventually make both non-masks and masks programs interact correctl=
y
> >> with both non-masks and masks filesystems, add:
> >> - fileattr_set_{from,to}_masks(): convert between non-masks
> >>   read-modify-write API and masks API;
> >> - fileattr_set_convert(): handles calling the above helpers as needed,
> >>   then calls fileattr_set_preserve() if neither userspace nor filesyst=
em
> >>   has masks.
> >>
> >> Note that this is only the initial internal VFS implementation: it
> >
> > Drop "initial"
> >
> >> doesn't include any changes to UAPI yet, nor does it include
> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> >> project ID using masks.
> >
> > odd remark - user cannot set anything with masks yet.
>
> Should I remove this paragraph altogether or change it to something like
> "Since we have no FS_XFLAG_PROJID yet, return changing it as
> unsupported"? (or something else?)
>

I think removing it is fine. I don't see what value it adds.

Thanks,
Amir.
