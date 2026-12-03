Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286556;
	b=NrTh/3CkWORn7dvLlCgXsEilDHVH+edHKwo6QvYeRWSy8hTRzSxoy9Nogp0w2Mhr++NE
	 I3Fgn0EN7q7bnfeI3AY8p+by2x4v3pvQja72zG5Ikuh5/EjipWqpv/DwGBrQoHe5wbRi7
	 JpSO/FBq1gOIlevdoubDauRbaq2kJo/IiuUwrti67376JtqsboaJ4vfUQ3ESKmaGGaj+r
	 LPnTGzPlD9YzIBTzsN1NllQnxCfeiZUKZqHJ46U90b89OL5Tt/qtybugfg2EBTsPu6o3d
	 xc/uDK51JbT9+QGaPCEjQw90HwcqhGRT1oQSx9DewMycjYadoVPWvzOGS0tl6KMddzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286556;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ZRzMD3OkK6AjipBL4NE7xQO4ZdBEKz3MuIAw+fXuoJU=;
	b=oVPlTKINNSgBmE8bP7PpPqcefKFb6QcYSJmCzE3n0S2ItqG8eqlvtIpXHMceNScbRyCv
	 PmZ1UsN3A0UT2YYSvZ/lXA5wd9vB8IKyyAznb0X4ViOcUjMQmb9bYylZgYrnkudawPkmW
	 H44aZveF5uGMDiMo3thR8fUEnUOZIYe/ve+2VRsavGWyMRouS+4TkUtooLiNYw13lV3J1
	 sml32Z+UGT7lNYbIUfFdFT0gWmNXHtGh4YIn6/JXKBVj3L9MCUnFt7u3ogA0oQFtXiDq3
	 kOEF3Ojsru3LzZn1qrTIBg8quVaslyuDnkheH2YzLPVshOXm6a1Lz+pZIM2ErpbXtjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T29pvXdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D9C606A32C
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 08:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T29pvXdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80F581F00899
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 08:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286556;
	bh=ZRzMD3OkK6AjipBL4NE7xQO4ZdBEKz3MuIAw+fXuoJU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=T29pvXdW16JzxDn0FF+RXAdrLG9ys/E/Ud7hZSiFbSyLqTLEvXPWihAnCUTCb34a2
	 w9oMkrSdWskiLh3jOpY72qRPjaOI2z0HeHFZpr0xF3nBA7gbpwqBqXJb6b82DzWrzY
	 onCEW7ScQxlPzZeNJxXURYALbarGFV8FItHhrBDb3BM+JUdX01s/kGeQSfldal8Pf/
	 R/fuxk5cDImMyxw5DKhiCXX2bPEhpC1UTPqarAnZWvGWKyLM1gE7hsgQFxu/pO9JKt
	 2q0Uys+44qRDi8po90ER5h8Ux/xkS+hGg4X7QE7z2iX0tdI/54FUqiO7f9c6Whxs2p
	 xx/I4N7IgVxBQ==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51c294cef6so808101066b.3
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 00:29:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEfhkPVb+/9kb5dmFordkBKpcUHlgfjos7oR7orvfLZ73iP1CpLkwnsi0dMnHcGS+b6UVuC@lists.linux.dev
X-Gm-Message-State: APuU4Z+rE1dcHSG0oDgu9DwhDJHjCfhlIPFX387QVze+387eS0ARF4BR
	psPj17qn8tZeBDRdHJSvaXtCiTlBcP+rfl8FitF51a67VktiStXHpgGiJ7QI/Bx6XSIvyZzt7wZ
	vnUfAvrFK5N5HTcb6qL693E2rT4+9vS8=
X-Received: by 2002:a17:907:9306:b0:c25:afb6:2d91 with SMTP id
 a640c23a62f3a-c513a52ab6cmr3276805166b.2.1796286555141; Thu, 03 Dec 2026
 00:29:15 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me> <20261201-ntfs-reproducers-v4-4-a4ba02e7444b@proton.me>
In-Reply-To: <20261201-ntfs-reproducers-v4-4-a4ba02e7444b@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 17:29:02 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9CvUJdELAW3cWaYLg31MKikLERpxLbqTAz6Nw=5sxAfw@mail.gmail.com>
X-Gm-Features: Aa3M54qOPTQ4fKI_Cm6EfdAj5m5iI1INE5KHLbBNQ_S4w29PED-vyniRvAHB7aU
Message-ID: <CAKYAXd9CvUJdELAW3cWaYLg31MKikLERpxLbqTAz6Nw=5sxAfw@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] generic: test a short copy into a hole of reused blocks
To: ernest.borowski.git@proton.me
Cc: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>, ntfs@lists.linux.dev, 
	Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

> +# _scratch_cycle_mount sets $ret, so the write's result is kept in $written.
> +# Short copies that end in the first, second and third block of the write.
> +for copy in $((blksz / 4)) $((blksz + blksz / 4)) $((2 * blksz + blksz / 8)); do
> +       $XFS_IO_PROG -f -c "pwrite -q -S 0xab 0 $size" -c fsync \
> +               -c "truncate 0" -c "truncate $size" \
With ntfs mount option "disable_sparse", this allocates blocks instead
of creating a hole. Skip the test if the target range isn't a hole.

> +               -c "pwrite -q -S 0x01 $((size - 1)) 1" "$file"
> +       written=$("$here/src/pwrite-short-copy" "$file" "$off" "$len" \
> +               "$copy") || _fail "pwrite-short-copy failed"
> +       msg="copy $copy: write of $len bytes at $off returned $written"
> +       echo "$msg" >> "$seqres.full"
> +       # The first $copy bytes of the buffer are readable, so the write must
> +       # store some of them and stop at the first unreadable byte.
> +       if [ "$written" -le 0 ] || [ "$written" -gt "$copy" ]; then
Have you tested generic/818 on other filesystems? I found that it
fails when run on btrfs. Could you check this failure?
Thanks.
