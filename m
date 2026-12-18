Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581985;
	b=2zNjMHbO3gasZ1OQCUmXFxMrf2mNR6YWUVXdXTnqHg8gBpJERyJe471RK11o3OhSuRU1
	 mk24Qxf7rnW+++1fYUCJi7xu3sXzJxoEsumjqJsJyF8ISMGJrjbTmsR2GebYvQt5BuiUI
	 v9t7D/pNOVwX83WoB3CISdbN2E935OXZ2xiBRvdQBEQat5INQAcmq4D+LWOoImyIEU38Q
	 eyai+SIXfteW1AO2h13oKk1I7HuMaayzkXIWvQ+BiYE1syWdjhSVwAaA11EpQgI4VWA3D
	 y21JlYxNGK8ofxz8nNYL5+aO3eAkhmtT3qypSeIzVP06WCRHGI2rgUuSg1oS40OlVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581985;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FZQu5h8bJI3FMsvDZXUUNSP4zy/ofo/M50ivySVb5nw=;
	b=D7e9xtcpmnhYmJUd0l8pweg/nGpheLS/mqiEfBhuvb7l3OsmsF5TIGwzexARJ6+LxbUG
	 ZUxeWwf2U3qwNHea3407mLR7oKx8OZPLHfmp/vUoe72ODVlGmy+M6/+4r8J7f846eGBGA
	 IMBg2Pbu5JXGz7l+EuSIai8r/gEgzLSAmiRr6V70TKa+09A6X7vBOh6BryTEqNGpW4WHZ
	 hqYI4VfZMcSB1iUjgSPvQahK83B1UslWajJH2hdnqeXGcgBNJBaAXiSouYCsmn03jniDK
	 9EsjVWwO5zwfnBCeRPk7xY4dzzbGnEf7AjlIpKCZVPGF/KYdMiWX5TYhU+XFe5IFUgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hlHz/igz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CEA606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 08:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlHz/igz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 036611F000DD
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 08:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581984;
	bh=FZQu5h8bJI3FMsvDZXUUNSP4zy/ofo/M50ivySVb5nw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hlHz/igzKTwdrYoWvc8lbnThA7VmCdXPTipoeQHYrTgiegJ4faE+Fchh05ZTDUqgT
	 ipqSB58aHFI3FRCPqROzc2p8/tPEc7ctRYrePYxKVI74jwC/cML0kD7HUqE+iJ/+N4
	 MqCTpR+h7QZJjnIXK7U10zyJGaZ+rNXEFM5T3NOYoC2Ces30rB5RnXYFtLtd+0gGPJ
	 UQltF/x6mweX7sIOOd5luGeurpiZxdJWUE+1yz9Bwlk2StVIPFRWYENlf8t4J4tuEt
	 vAnEGhX+ShDVUj9b8lVAPShscUai2mYpFk3aXvxtGMPuUKqQu+8IC1XuCermp+h67w
	 Z29xdywIHvphQ==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56b64846dbso95655966b.1
        for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 00:19:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHvQbNzvPJK1AlwazwoIi9RJ5wuvaj9GIpESKZu/0rnNf5xYHVyA0C6/ZGbn7C3RnSJSwRu@lists.linux.dev
X-Gm-Message-State: AB4q+uH4bqKWMEGRq0SkxHfy2AglHC1KvaGQ3wwKtLyHfb4xITopUSDH
	bPlEHKlYFO3OrBRpLEA2ThoqP/g2HKWtvYf9WId4X45AZtKqq6v+vBuVJDfrfSjzH750tzGPACR
	LnKrTRtIH3qeAQNkYWzvc/WzTZ2J2xQI=
X-Received: by 2002:a17:906:794e:b0:c56:854f:f80 with SMTP id
 a640c23a62f3a-c56a36d9d72mr336945566b.10.1797581982604; Fri, 18 Dec 2026
 00:19:42 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217113513.568-1-holyting07@gmail.com> <20261217145211.213495-1-holyting07@gmail.com>
 <07521e4c-f627-4f9a-8b94-b0d5f89ad776@163.com> <CAMB6_ZgSiP6gvheyF3f17QMx3whNhSqmmWCCY1-H+xAm=frk=Q@mail.gmail.com>
In-Reply-To: <CAMB6_ZgSiP6gvheyF3f17QMx3whNhSqmmWCCY1-H+xAm=frk=Q@mail.gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 18 Dec 2026 17:19:29 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Acf7xtehw4v_3b7XR5yMzAXJQ35cvrsf0QdvFOgZfOQ@mail.gmail.com>
X-Gm-Features: Aa3M54pMUp7dnA-rVbA4MBI4hswUnm6E6N3RTXp_UarOzpd5kNEKf_vRb3FZyx8
Message-ID: <CAKYAXd_Acf7xtehw4v_3b7XR5yMzAXJQ35cvrsf0QdvFOgZfOQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: fix bio sector and length for unaligned
 synchronous attribute writes
To: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Cc: liubaolin <liubaolin12138@163.com>, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:36=E2=80=AFPM =EC=9D=B4=EA=B2=BD=EC=9E=AC <holyti=
ng07@gmail.com> wrote:
>
> Hi Baolin,
>
> Thanks for the review. Agreed, ntfs_pidx_to_cluster() has no users left
> after this patch.
>
> I'd rather drop it in a separate patch, though. This fix is tagged for
> stable, and on 7.1.y and 7.2.y the helper is still used in fs/ntfs/mft.c,
> so removing it here would break the backport there.
>
> I'll send a follow-up patch on top of this one that removes it, without
> a stable tag. If Namjae prefers it folded into a v3 instead, I can do
> that.
Agreed. You can send a follow-up patch to the list. I will apply the
current version to #ntfs-next.
Thanks!
