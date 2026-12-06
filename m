Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577088;
	b=ZCyxE1DO+gPSBeTftP2VKX1igiW+iFQ9XwGtWgl2n4QhkZQY3c291+oEgXzQhQ5qxgMb
	 DBTX1YsI8eSrTinu16d4nh3ntlIr+wZROfweAMq8wcrsoMggbpVANdnFdqUU5btW9HJSs
	 aXJdQTsb9+H11zSeYjxs+Lf/WCrolfgtAcS6IAvXjGjbIprl6vH9diGYAMkLHwEGEbLp8
	 OR9aW5IhlW7bkymwTtnovr/EQsM9WMbRMhOBOQ7HLARd0yKeRdij+YtRWSHbwyJXFwbJj
	 LklbgC5IpGAhJZ/Rp2tuHXDAoInIp2O8FNCZrATmp9HjRI48XDWlS6ZBDaVUovcrVqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
	b=IINsrL2SX6LJ+2z2ehJvz3v9Z/j3ctmvs6gz+fvGiVxJJXhjV+Kbl7dneh2kymx8qnOe
	 TFfb852O7T0KrD5rPy3jUFL+eZszICCBopnDwPZ4Vj6pnOpNvUw7AzFwBtbOSvsj1let8
	 1ZSQ7NkrRU55aGJNwJngO4Gh7w6vA8ppJxeA3XV/AKcEqBKuBpQhEGrHRHBSJc3c7Uzxx
	 OzVPbJA4jhSfXlIh/hWSeO4YQt3HBa14FPczJHWw+3ONUBLZCsZp5N6B4KWKhok1T7F59
	 0ENxhk1qJasoee1PUgJ9kVza1+8gZ8AIdt+AAZG4D1TUgkNe1VS0SDXZFkXRyFd/VGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAOukBi1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9F8606A332
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF9F8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAOukBi1
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so3849107a12.0
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 09:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577086; cv=none;
        d=google.com; s=arc-20260327;
        b=lL/Z+yQlmCyOZ/Yrf9IfzYkxeiZfROtWziH1+7jVO7Bpxf3hYPB3YEYEh5E7zNRmm7
         3GUOUV+/PbjbuQRFwNRK47jXMUcK87Zf8DdPk4/RSz/6+VQ2UJVJC1vHtVvw5YC3Jtz0
         MF5rE5jZ31QDh8eD+0uJKf2Y7hUxodRnTM7Byjvwk/f71n9jMSWEFWcjzd/IbqChb/SY
         oecgRN3mfybl4mgweup+ORyqq060sK/NOsSnGrHcx5SICGxckDv8BgOobpyle/lGROzS
         MMW8ABu6YKPbwPD7XpUWHOnLYuzJ22NNAL+q9tiduMFTiMrmjf88aC3mlRJ9cyQuMeiI
         l9Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        fh=GGvCz6PN1uKyS1IrxM4bg1pklQhlhMOJ5P52ZI9lbQU=;
        b=H7IiXU9Mgjg+L/cUc4uIHVIFWWxeefRtdg3CA0fCryzGHAps3LS71cA2WzeIcSe244
         +hzcYqWDHNoigHHcsO6ladDbx0HKiNvrDZC/dgoeEv/q7K+75HPWDY123dyQxHg90s6y
         5mnKJcpzv/tBpOQeBtQQwolNgNgqfrDGSfbc8ys8IhDlojdArlYiZ7V4NG5culDCLHPm
         +b6k0jSBQSMG2iuFz9P9a9vKgm6EshXGuqHgzluOsY6KZa4jmOc4kZXqY8y8TtRcgs+c
         JJlmBoXAbLuyXhEOuWaweVwcxroY64qlm5YJqpdfnruJ/r50h2o2U9vh8DVsW3xt1R4a
         oBHg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577086; x=1797181886; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=NAOukBi1ye2cyVqrqEgikDqC/6HbsiPdCZedLyjy34q8fEBbAnI6nyu5Nhlvktt9oP
         bpR89gExMnmEtUZmBVQZjyPJ6mgLuyHMVAsChNvDQSdzx27UraYS0nLt6hNueEhtRugr
         6rxgtSsLz/JeagH6sxQqs17/Z+4eacVw3CB7UkT2FI7JqBuHFy8cXKy/D6yy9VjVWpQg
         s0X0r+7ZgzMNvuIs0iYKJQ498a0TPLzMfhYaxLJvMG3xICWXAT6TddmF9f0t3JuCJfM4
         qOmZnObnZkBO0Cmr8oyEz5uXQTlEe1ibgF3XI5UWdCckvBTjRX13QQh1lQc4dFs34UJQ
         TBkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577086; x=1797181886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=NSR4CNn0HlXxVdmUe0i5gBxM5P9j3SnYSBZqtA5Bz1MwdsdgOj2xOgAFwVOcDr7rzx
         eAmlBLGqN3yLHReQ6VfTBMZp6RUQjXCutPahUEsUQkFycB+kbRlTy25jFHB9oN64/d1W
         Okfhxga1QXY3N0vG8Yo7w4H8wJFQ4ppLxs8aDow++vNDVbJ+SLYgQWs1ytI+lyd2cDT0
         fMGFwjQc37ZzHeZ0V16jsPC7o9339G/yK3SJp3OJ+YwWo02kvXHsPtAZX37q3hG1+WlF
         zvAtqzeCuZpOW3QjRk3JVaWuXb6P6dEAakE+hRB1+NHwQjYhN9IaJVezp6e1MYWIBpG2
         FqKg==
X-Forwarded-Encrypted: i=1; AL+hErE9vx7h1CKW/q1GrnsBUWg+/O6pksLhJqqApzNtzDyOfl+zPNCAcvvQHTWaNDfQqLOb4QgQ@lists.linux.dev
X-Gm-Message-State: AB4q+uFuEcyBxLH+bgE/TvDEgfI7OTzrWeD+/EkKE5Pvv0PRUWiVwdJ7
	hz0QH2/Arkktwrc5shZgEiBgCg/T2EM0rHghCR+mcMFk/oPMbyzzQNFTsnJpM5o0JQ4kzR41avK
	j1ASQ8Vz6kZATOElp58Qux4W4CUIRTT8=
X-Gm-Gg: AZFdTZdhbysu9k2iH0vqDR1fr6dmD8KJ6zz9Nr0P7PI8tHKUUcYtNjMY500ImyPl67E
	1eiqVlAru/2mnR30c+xZiI9WMZMOtTerVYshfw5qatwgt1kHvFlvn5Tc0fgstyvVEYAXeajsHD0
	kD9JdGl7Gt/Yi896yPvjeMmTcsdWE5lR1FM8ywPEHES9LQqPoNPoyg7C12hs38Ovd7k2vSluVkf
	L7mOseu1t3XPisWEaopQQgt1el7f0BW6bc/ONJjwSEtPN+e6xHQ56n1JEZ9zIgPxARhIgFdfF3d
	G9GVudFyLUhyZ43OqLvlqBFkDd0ZaiZ4GuVmWLiDC9BAwhBhxP2cArKougS/yjZc6PoRCEqKuQP
	2pdg8HhrMDXkYxmohk1qWVwAr/jl5riwKz+Ii+PiRkKhuiN2/YFloBdimJFaWejPNWD5MuC8=
X-Received: by 2002:a05:6402:c706:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6bc9c6bc994mr4237274a12.16.1796577086006; Sun, 06 Dec 2026
 09:11:26 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:11:14 +0100
X-Gm-Features: Aa3M54pltGY74ln3v9ltAyP7zN7kvqiFKu_b6MVcyL4Qkfz5NLe0dDuJclxmzzI
Message-ID: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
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

On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.com>=
 wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Add transitional get_only_masks selector in file_kattr for filesystems
> > that want to advertise their read-only mask on GET but don't want to
> > receive masked requests on SET.
> >
> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr(=
)
> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, is this commit message correct?
> > This is what I understood, but I'm not 100% sure.
> >
> > I wanted to mention the actual bugs fixed, but since I haven't
> > understood them that much I didn't want to just leave the robot's
> > explanation in the commit message :D
> >
>
> It's ok that you framed it as an API patch which ovl uses, but in fact
> there are no other users in-tree at the moment, only a future one,
> so we can frame this the other way around, as a property added to
> solve an ovl problem:
>
> ovl: do not accept masked fileattr set requests
>
> ovl_fileattr_get() reports the real inode's masks as its own.
> When the upper filesystem supports masks, the VFS would send
> overlayfs masked set requests, where fa->flags only contains the
> flags selected by fsx_xflags_rw_mask.
>
> ovl_set_protattr() treats fa->flags as the full set of flags,
> so for example chattr +d on an append-only file would clear the
> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
> not catch this because the request does not select APPEND.
>
> Add a transitional get_only_masks selector, and set it in
> ovl_fileattr_get(), so the VFS converts masked set requests to
> unmasked set requests before calling ovl_fileattr_set().
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>

On second thought, after seeing your answers about failing overlayfs
tests, I think that overlayfs should not report masks at all, instead of
reporting the masks of the real inode with get_only_masks.

The masks of the real inode do not describe what overlayfs can do:
overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
does not allow changing CASEFOLD, and before copy up the masks are those
of the lower inode. This would also take care of "bug 3".

So in ovl_fileattr_get() something like:

/* overlayfs does not support fileattr masks */
fa->has_masks =3D false;
fa->fsx_xflags_rw_mask =3D 0;
fa->fsx_xflags_ro_mask =3D 0;

This should be done in the patch that introduces the vfs interface.

Then, this get_only_masks patch keeps your original v5 commit message,
without the overlayfs part. It should document the future user f2fs with a
link to explain why it was added without an existing user.

Thanks,
Amir.
