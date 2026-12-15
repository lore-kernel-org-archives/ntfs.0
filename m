Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333367;
	b=uOqBf3IslSQrj9UZco4xwpPxGoOT0Fjc8SaJm1ZBsOmqRtrXC+2HEmTTz3bOnboWm9wR
	 PhmDhEu+/gxVZpeIgmdWDG1hrJi7lBKBXZLfKKloy59gS/0rPPpvvXzTr33mxhNbt6+l0
	 KebtdSt5A7d0AR/I2EA0YRxNvYW9f7tHwZsfNara6efEW2fx1zon/+FV0pTKWAt6HpbyB
	 CEu5l3UFRsTnInaXs1QgocQRKGhPuPQHuPCgdwY02volUHmvQTiC5EAf8VV0vRRnHLUia
	 FHkq8qi6tDKUzs+gE9R6qBuVmW++HvY6N9CAUsCR2niRw6MtTszsVJzY+1K/Pkydptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333367;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XirFZY0NpNBC9c/Dkp9g4H8Sb9FDN68elbCol2sJG8E=;
	b=T90UqgHpgb7/7Qoj/CSu108jm1xJSFksRwBGHDFDImbuV/e3BbFaam2EuEpeXFYcaj3G
	 mPqxC3zU3G1KnApJfRYvnot7FfS28LJwNTIcKEmo0KOHrlARj8RjutWFYcCILsUF239n8
	 YdvuFJ/HjproFSAu1bo+kwiIvdY0ip4md4YwwaOi8CkxEHqlDV+zP13om6J2XfU8KleXt
	 CwROl3ejYrugmv983ewZ3mDY+Wca1KwYPpb9MXW+g1EgMmj0P++/tvvhzIaNNQ3Xqu9rE
	 97knKcTbKM/8grbJSvhwkn7+hh7F11ZOrBzLnb345R8mTr6BmUVNfN8lUOLP8zIeiAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBEByYCf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04553606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 11:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBEByYCf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C29D1F01566
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 11:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333366;
	bh=XirFZY0NpNBC9c/Dkp9g4H8Sb9FDN68elbCol2sJG8E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OBEByYCfRWVag4+2EKDvp2V3snRL/LyBUwnfT7omAwyPXLKfJJ4jbIqiTejS8sqNq
	 RzY2obdwf6DbbZOED9cBfvS7QguwTyb+iTcqarLwYWnSsP12g0ioiYPzTNfLMXrGhW
	 vPOWNlnH+Q1gbCOqpuRiF1plb/Kgtsep0rDWH1eMT68Ga7wVbhbG/KIaUNAzhOVDMt
	 9O1MNTXWFrycq/LoaicWa/EMR/2s7UFKR7I8L5J29yYh27D8sFl25uvktqhBnNlg6B
	 qhG+5VQmuhATv+SRQHwGKlHjiDyPfc6942c3B51N2C4kCOb+4Tqc56CbNz28LR2oya
	 eLaQYuqZqpSKA==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a574bffso111931366b.3
        for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 03:16:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4hc3ly9Hs90AAQwZBAuzSqrHe+ruVg6CR/EtcwUjTrAvaJbZ7YSs/3VwMtkAlI2cTxC9q@lists.linux.dev
X-Gm-Message-State: AB4q+uGzB34QAauoPym5BZhoKPAolxsveBLLQY0NaAYZI5pHeur9gAFb
	Wydih7ekoJTKHZULZs0ve2lASVNCzhhDSjYQ4W+y1qQ+IxxneNVU3346n75TX59MvJ10DBny2wd
	CH+eMN1yxYC4lHLTdhr91FfsFNW3YdJ4=
X-Received: by 2002:a17:907:72cb:b0:c3f:98d4:dfe2 with SMTP id
 a640c23a62f3a-c55f39a3cbcmr676586766b.18.1797333365096; Tue, 15 Dec 2026
 03:16:05 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215061615.798860-1-hyc.lee@gmail.com>
In-Reply-To: <20261215061615.798860-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 15 Dec 2026 20:15:52 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9-4_V=6HTBik39w+LHnsxk=sr4BsbgQq2HO3nrV+_uzA@mail.gmail.com>
X-Gm-Features: Aa3M54oR5xpTdQYDeKsud68PDhhftzRx9lFEJC_rY8GkbWCBu2TaqtA9C99evC4
Message-ID: <CAKYAXd9-4_V=6HTBik39w+LHnsxk=sr4BsbgQq2HO3nrV+_uzA@mail.gmail.com>
Subject: Re: [PATCH] ntfs: insert a hole directly into the runlist
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:16=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wr=
ote:
>
> FALLOC_FL_INSERT_RANGE always inserts a single hole. The attribute
> code allocates two temporary runlist elements and looks up the
> insertion point before ntfs_rl_insert_range() looks it up again.
> Splitting a run also adds the split offset to the right half's LCN
> even when the LCN is a delayed allocation marker.
>
> Pass the VCN and length directly to ntfs_rl_insert_hole(). Locate the
> insertion point while validating the mapped runs and terminator under
> the runlist write lock. Extend an existing hole in place when possible.
> Otherwise allocate one replacement array, copy the prefix and suffix
> and adjust only physical LCNs when splitting a run. This keeps the
> original mappings intact if allocation fails.
>
> Shift the trailing VCNs including the terminator and invalidate the
> lookup hint before returning to the attribute code.
>
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it with Baolin's tag to #ntfs-next.
Thanks!
