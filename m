Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116982;
	b=ZD9gaYe7EWbpXv127P+FDzbbJPGjIb117f8g0iaxjcDo1th7iF/BRV84EUpddX/AQ8OL
	 BVZNrBzcTEnDDcT2+ISozsbppLo4yeYZ0om1Xerrdxlowr8tErBO5zwp+SrDHIlmVViDu
	 kc922dg/Djb32QO+jejMT5ipRGwcB+YkKt2C4hWd1cF2v5dAVdNmLX2yHb/pKUIZOrBJ5
	 ULzHQh/fLKUCZTQJGQ8lJTVMBhRPH71v6+Jdp7IT7QxEVPyBmmv7y7rvz7vi3PaAsMTLp
	 EweJZoGUR4fs7pdCxHFYnYIXB7zEyVH7kPZlTimNQ4xdZOcS3FGgrXLPurMYLt0yKnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116982;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SVCSeV8NGkJMvexEmJyq7g7PdRnqWgHFopRems6f/U4=;
	b=iiZkfWBjyEEkdIFUuERxuYyA80rDPoW6C9e/RjI6Yo6tnKE+STrrjyf05YkSzY+aJyMW
	 CVw1hGs3OOHqcnCdmFfBkZ6MAh7nRbVYCXRktXX3+GualIt0i3sFJbdpw7Fin/J2++zUH
	 ps+WVirEDvYLI5qJVKdTfPZUxPvtfFJHPAB7SGkmIv9NHHcEJAOxEcGTDRZjSDEfGHKoL
	 IkcFI5Hr0sjuwM+qpfQwAed7liRHc+oa95SFUaZYLTYIFXIHNWiyHHNkB8QuD4838lLnF
	 sfRd1OAwsjN+dudiwUc+3WNsmpGMUpqgpQLUYaEosWqLTlzVRsJOK1BL7ZsIvsR9QpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZTzMse+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C0B606A321
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 12:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZTzMse+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7143B1F000DC
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 12:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116982;
	bh=SVCSeV8NGkJMvexEmJyq7g7PdRnqWgHFopRems6f/U4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FZTzMse+7tk6V9n8X3svBOHYC/Cls5T2xTnyzBqzUlMD7K1xb3xjgqM0W45OxnFqg
	 n/XvpqOfyQVr95b8OA0oqcAEBVSRub1eIUXx4PbIXsdjYMY+t+Ixa371dhtw9NQuOa
	 kznQhuXbfPS7a4E83fO5R27E1sSWynWU3EVt1s0KuDr7NxtZvIt8m1evnaT7vV/DXJ
	 jVc78bZBJtoemhOIm/7BYtpMQ9SHrurQJ2qxL26u3upPgq4f0sRZAFWbQ2M2ax0vuc
	 AyVyWSDCYf086wt8gY3mn22omaqDHeJd21dvH+ocxwKUsGSKCww8gV88GyeOrGuDRO
	 ifNUIwBRJKzRw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56bf0629c1so500898166b.1
        for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 04:56:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHmFVFx9yYdm+KRnstmJlIRtoOYAxS39MDIdhTUwlHOaOZl2VXbJl1csSMYt1x17pQGT/LO@lists.linux.dev
X-Gm-Message-State: AB4q+uE4GYID+SvqoHPetmGYCoAqhu6sVGQreHfVLmkp2pW/OaSfe5tp
	ZZctW3POuO9/pU3WVKVpq3N7ObEggOx3VvyutclILeqR4PaoKT3HOrI++iVzmAurmzQKyM7iuUB
	P38FWHf3+txHAdx0Z3Wn2wd5i1+ujmjk=
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id
 a640c23a62f3a-c59e139e0f0mr680192166b.28.1798116981110; Thu, 24 Dec 2026
 04:56:21 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
In-Reply-To: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 24 Dec 2026 21:56:06 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-uQZ9hCJqV_qvNXpoaa9cOfr2TRANngEwSs5WVSPybyQ@mail.gmail.com>
X-Gm-Features: Aa3M54odzMrF5U1xfF5fAxhIr_HxmFbi2cfp7_uGDkcD1J6AIer7AsDiyQK6tbc
Message-ID: <CAKYAXd-uQZ9hCJqV_qvNXpoaa9cOfr2TRANngEwSs5WVSPybyQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: check attribute header length before reading length
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:59=E2=80=AFAM Ruofan Zhu <zhuzhuzhuzai@gmail.com>=
 wrote:
>
> The do_next_attr_loop label in ntfs_external_attr_find() only verifies
> that four bytes remain before reading a->type, then unconditionally
> reads a->length at offset 4.  A malformed attribute record with only
> four bytes left before bytes_in_use reaches past the end of the
> resident MFT record and triggers a slab-out-of-bounds read in
> ntfs_external_attr_find().
>
> Require the full fixed attribute header (type and length) before reading
> a->length, while keeping the existing early AT_END handling.
>
> Fixes: a198a0c4b898 ("ntfs: add bound checking to ntfs_external_attr_find=
")
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Applied it to #ntfs-next.
Thanks!
