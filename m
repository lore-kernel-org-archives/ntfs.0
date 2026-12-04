Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391467;
	b=XRG0s6cx8vEqc0DtkerCZVYcuxb8ygOw0iqgtq6eOPogshhWrngqEhwENzDkh0+zlTpO
	 BCTPl+AoGYeU8JCM7Yb1C2J97pHVz6yvr1vEx3EsWKwsCOUvRebeoiRiyA+wRlg1gcEhr
	 6YIWrcv/w9gmtMvn6JmcfTamCIbdwXbZo/fQM4i6KrZZ9oy+h3jg88ARihFfgcvZ9HvSb
	 3nSxd7aNt2jqR9VSFoziUa7WK0ejQ9NB/U5a9CHnSdewFycwKp7mYjlokkw/wSg3hi8ek
	 W9H8NidVT87+AX6Mx36Zla7Y6zzJ9Y68bfty0su1WadoqoCfmHO73qZOar2ZYa5+qiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391467;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R7dDUSi9xXR45++Zd/DHat9E6MiuMOhi4BE+PBEjPxA=;
	b=YzJZIfhyQ5JVywELIlfPqJNEm+Vp7o0+0cIQsu1vo16/rzAoeBOy+mmVG8YnOnn1e1iK
	 bI/NR6/5J3LxTeEwB+LFSA+3X4KUU9Fs4KuXjD8ULsSMN1Wz3Ns2+Kafl7xQ7iVC2lcfq
	 impQoAzpxefz1XFjkFsErdl1i/yVgg80coFBmzccg+PjLz2El5NOL8SiTSlH8bmzw6JvR
	 xA79BXZQotcKqPpHu5sYuyM0BJMf1IP7vIaWneQLbTObY8R7ct7fo0eh07Nw3GgnlKIJZ
	 vRLRueeMrvj7SSXZtgm7XaMyoEa3h3OXeWHctYMtzXnre5Ky2w8LkU5lntk6WyRu9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DI/LccLy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D601606A32C
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 13:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI/LccLy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FF271F000C2
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 13:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391467;
	bh=R7dDUSi9xXR45++Zd/DHat9E6MiuMOhi4BE+PBEjPxA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DI/LccLy2Lhjb/L2Qra/Svq271wc5O8Jk4lLHiSH++bMnbpxNvyKnQX8VdWkSKgE8
	 q9lFhRIjyNr7n04e6M6ozVBUMv97vHZMpZbROyy65w12lsvlLIp2Bh2LwzfYHJXe2o
	 EB7FFtRve86kEfZS19TZrpKDhSY+S0MQ2+yhYSYFOnmjgKO+mHhGyKcfJELwtaVm1l
	 K9jjcS/bxhaHLZocdP0CnAd9a0Ak7IRbOGi7YN9D0sPmU4niO7JxuoAsGjBjTjOQfr
	 JoRO+pSi9ODoABc5qKLBESIz7uwLtjaOZ/SeHfUiOJ4yRgRGX1l2x9xnwQKd7VV8lE
	 y2l9B9nJ8syGw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c511c0e2826so126334366b.0
        for <ntfs@lists.linux.dev>; Fri, 04 Dec 2026 05:37:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHbZWmKI9NnGMKTu3bEqkmJp5JZgOQguMUhC1bHVgjj55FWnZ35lcWqtT25S102QZwRtnIo@lists.linux.dev
X-Gm-Message-State: APuU4Z98aZhpDMMOj+wWEJY2wA3opZwP/FZDei1kdNguCt7Lz4Z8fVfH
	fwWDa3MY488uNFmSbUI9AMiuD1TTZZqZ7uDNV3E91x8E5/HHN6J3ty6FLCcS64qmfqZnYnh62hq
	YHIM7/Zr9qfrsIw+3wQ4y+iw37KtodbI=
X-Received: by 2002:a17:907:3f9a:b0:c52:5646:aea2 with SMTP id
 a640c23a62f3a-c5261a3b3d3mr125615566b.7.1796391465802; Fri, 04 Dec 2026
 05:37:45 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
In-Reply-To: <20261204055442.3619912-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 22:37:32 +0900
X-Gmail-Original-Message-ID: <CAKYAXd81d_CKHKL81EkDRroMJFVE4Jqs27gizTsCOVOmkJV4Tw@mail.gmail.com>
X-Gm-Features: Aa3M54q-2UAEWbo_qmWb2_oWv-JNG8JQ74ZjWV5NpdIKIbGEERrEo0NBhPv1UwQ
Message-ID: <CAKYAXd81d_CKHKL81EkDRroMJFVE4Jqs27gizTsCOVOmkJV4Tw@mail.gmail.com>
Subject: Re: [PATCH 1/4] ntfs: validate phrase output before advancing
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:55=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wro=
te:
>
> The LZNT1 phrase-token path advanced *dest_ofs before checking that the
> result fit in the current sub-block. On malformed input,
> ntfs_decompress() therefore returned with the caller's cur_ofs beyond
> the failed sub-block even though no phrase bytes had been copied.
>
> Check the phrase length against the sub-block bound first, copy it, and
> update *dest_ofs only after the copy succeeds, so a failure never leaves
> the destination position past the failed sub-block.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied 4 patches to #ksmbd-for-next.
Thanks.
