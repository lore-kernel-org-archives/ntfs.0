Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988951;
	b=Sjshtg0dlRUbHbV21fKsR5wLAlOn+2gqg+cA0gcvvgIi5jflze8VldH9UHjWWyCB/V2/
	 WBxeRRa5oz8tgNR/d/pQLFdHOr1FOi5W7r3Wq96mgEFJe9lvkRCUFk9t1f3W4mLdyRNHR
	 JhbEbLLrxwp/c8QQDJ9Eb9pfB4DtBwEx2fdRbO58Z1WRwoyykyFjgeTwPrAS4W0yctCqH
	 2o0NaSHOHu+1hfjavJurmQwCoZLqH/2VoFvqvdc95xbX2P8Slf5Ymjc7TmHhbSnfbXRG4
	 I+GBUBcFpxbVLifAw1noY6/W6o3/nu4wcRjkIGjtWH0L7WKPChC6mMTnFBhz4lbCUbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988951;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zmRWDDc+D/BjqKHWRKX12VDDyjqnPVEdwZSzFTGjajM=;
	b=u7GWuErVHToKBEXJlCKbCN+jwC9F8Qicgknt5wKzehkU6T0dW6RlUVwnZ/UWeMyUEhe0
	 +li180oLXzQthkBNnpM1BqX5WY1f99btUzeRPiBiVgwgllokI7tT3rcZCoi1Y+PM+G3zN
	 g/BdJ5GJBFkSphaNiREKK10RJSzhH9+uxO8xqzYGlOQmBDjyAQibaz37ON7AdUddmjR5u
	 h8X2IWigC49vCp+F90FixPUTruILORDUy6ZviqWNUzL6yANHhs+M6LMHPADdCBpPdiuze
	 E1msShaj80PFBHgW8nu2uyDpMjQv66ZcKBFnMVENlFlUP7Wz0QijeSfl5MTkoz/NoCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT5DKtKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82900606A31D
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 11:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT5DKtKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A541F0093B
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 11:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988951;
	bh=zmRWDDc+D/BjqKHWRKX12VDDyjqnPVEdwZSzFTGjajM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QT5DKtKhhSdKkIWGvtMQzyTVuzTzzLvC4lfbLmChgDDekKIl9GifrW2AJqziQSM5Q
	 NOrV/vK16IX8FolXoTOakAip4emcYPFKcat8wRcoYD3RF5JiwuWxsIxu2a2LJ39J3l
	 bxLpkzuongtUcpzzwT0eoHHFDwDiFMA6TM5XyEhhP/UhWp53sfLTic3kaYC878poo5
	 7joaTESY0YI3Zao15RilkgutAir+KWnUDStgHibbGaYbUp/SjdNoEnnCmw6NCvBf7H
	 Vi1rvyqifOC5G2p5WNES9gsHvr+EobLPS11ydIReabK3SUvP5rB3/AmlzK/fjAo8PB
	 GpHQRKrL6i4VQ==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso867980a12.3
        for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 03:35:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHPhjscTK8lLxi4fJmKOepXQnMM8oEhI5OpeqsZCQIWElaePi5syfZmfYgix0NCyIhp+34a@lists.linux.dev
X-Gm-Message-State: AB4q+uE378VjsO4ECPYvrO+BuP+IUKCbvR5OwEAX2vPxmOd5iX6BgJDx
	xmlcDRRiz3BCj+/FQoJltwFwWyO+S3z2aARQxaKeyYMf5EaxvwhSyBJFDWRKUEC9Xc3nVDkG8wp
	gA8rVocj/6+wcD+Mj2PSBpy4NRZQkekA=
X-Received: by 2002:a05:6402:249a:b0:6b7:221c:beb with SMTP id
 4fb4d7f45d1cf-6c165cc3c4emr1419562a12.0.1796988949692; Fri, 11 Dec 2026
 03:35:49 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ntfs-extent-flags-v1-1-0d6ae579fe23@proton.me>
In-Reply-To: <20261211-b4-ntfs-extent-flags-v1-1-0d6ae579fe23@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 11 Dec 2026 20:35:37 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8e0AN1N51nTOqAmQyPKbTGb8u-2G9SeBu6hivRY6dgNA@mail.gmail.com>
X-Gm-Features: Aa3M54rRZv6ijO0Rtt6UFwosFh3tbhmmU2p2Sk_E-rDQg9o-aRNHr_ypeSZ22Hc
Message-ID: <CAKYAXd8e0AN1N51nTOqAmQyPKbTGb8u-2G9SeBu6hivRY6dgNA@mail.gmail.com>
Subject: Re: [PATCH] ntfs: give new attribute extents the flags of their attribute
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:49=E2=80=AFAM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> From: Ernest Borowski <ernest.borowski.git@proton.me>
>
> When the mapping pairs of a non-resident attribute no longer fit
> in the records it already has, __ntfs_attr_update_mapping_pairs() moves
> the rest into new extent records, creating each with flags 0.
> For a sparse, compressed or encrypted attribute the new extents
> therefore look like extents of a normal attribute. ntfs-3g and ntfs3
> both copy the attribute's flags into a new extent.
>
> ntfs3 validates each extent by its own flags. Since commit 20fd9f64c005
> ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()") it refuses
> an extent of a normal attribute whose last vcn lies past the end
> of the volume. When the mapping pairs of a sparse file written by this
> driver fill more than one MFT record and its last extent ends past
> the end of the volume, ntfs3 therefore marks the file bad:
>
>   ntfs3(loop0): ino=3D1b, mi_enum_attr
>
> and cannot be read, although this driver, ntfs-3g and ntfsck accept it.
>
> Pass the compression, sparse and encryption flags of the attribute
> to ntfs_non_resident_attr_record_add() for new extents. Make that
> function add the compressed_size field and set a non-zero compression
> unit only for the first extent (lowest vcn 0), so a later extent still
> has neither. Readers take the compression unit from the first extent,
> and ntfs3 refuses a non-zero value in a later one, so storing it there
> would make compressed files extended by this driver unreadable
> for ntfs3. ntfs3 writes later extents the same way. Extents created
> before the attribute became sparse are not updated, as with ntfs-3g.
>
> Reproduced on a 40 MiB volume with 512-byte clusters and fragmented free
> space. A 52 MiB sparse file written by this driver ends up in three MFT
> records, the last extent ending at vcn 106494 of 81919 clusters.
>
> A backport needs commit 8deea344965f ("ntfs: only require compressed
> size on first extent"). Without it this driver refuses sparse extents
> that have no compressed_size field, which includes every sparse
> or compressed extent this patch creates after the first.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org # 7.3.x: 8deea344965f: ntfs: only require comp=
ressed size on first extent
> Cc: stable@vger.kernel.org # 7.3.x
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Applied it to #ntfs-next.
Thanks!
