Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025451;
	b=PW5uAGhchczPLfHlvH8vR+KU7IzIXi8FXKJFTTrXkXVlykZm3kKV9Dhaq7XhYVoDjonJ
	 xYe0qq1KtvMDpV7TX64bIlNr2GEtu/Wadu6MRiUHgF3HB42rndzCyTY1vsszHrpK0ObRh
	 N/snVDuYL/vjhaVXuyyC6O3q+L7n4aueW4mwDlT45DDB7M2i+qiV+eYD8ptEw2r6FfNH9
	 ezG7GlgYzXoGWSAqDFrwwDPbN4Qjsb4sY60y8uReXnomzM6ug1SNOGDO6RS7CkK5n2nV0
	 5ji00UgIXg9H6iTlJ+B+4TuulwEglvTe0WEDwA/OflxLyH43G9qRxF+tdl2/n1NRbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025451;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wFX+aOHoIKoOEXRg3CZYUU6G1ikKubmSujUa2fCq8W8=;
	b=PfVCyqT/1ZGeUa8HU1HyNOxxCP1qrJCWA4R48GM/tYAMcex4BptH7ybC2ndqTBDpMkrx
	 ukJq5e2soYPiL+xJ4x/LEZbzljYmUB6X89bJLJUbGBF53TGsSPd6z8HDC3Qv9CblLpU1R
	 z0tIuVri0aW2CMnW5obLmmbnx4jpAp5wDHptISENu5ayinEHfXBbDpJhLLo2dVYaw/t9P
	 HI4u1m8S85Y8BoXMlm/fTnLwtdkL7UNlR6rTSkbZErhobtJMlaL/fnb5zX+enrhEtw98W
	 1I79H1DleWHlpxM8L0DSzWDSQc2IqfWZBrp/GpVezqY4mrdYaZwlKK7YnATZOLUzpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="obly/F3g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4923D606A31F
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 11:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obly/F3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9431F000DE
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 11:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025451;
	bh=wFX+aOHoIKoOEXRg3CZYUU6G1ikKubmSujUa2fCq8W8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=obly/F3g2WwlNns2c3W8MKIcUssXZahbxigx+Xm21uvl3a6OhMrJok5je0w083PH7
	 XgHHsGmph/h0eIt3hHk6Y8ozGqBYtcKIQo9YDxPKMVVaVMOv/0iSkh1o5//e1StUvq
	 o5ZK/YhRz5X9AV0YrgXwa0ZCYkakR30AELqaXHnJGFxVA30xWj5JJ0Tkc32Qg33Kjs
	 6YMKOI5nIbHozjYZ+A9odj8Vr15H5XQW+LCqbh/aZ3lOqovVN1PHHdynoFK6HTYyYT
	 vXIXV8UulPNroj8okq3tODmOB+K15eI/06PqiO+lRUWrJjY4prQD61Xamd1lubeey9
	 CN8UDWkSVpUMQ==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso1964093a12.2
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 03:30:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7f1L4EpVrqnsP/nDyfjr5onwfdCSZqQjH2kwk65xlrHQ4pdkq7FSLIUTfpnU1lkKDh1Bm@lists.linux.dev
X-Gm-Message-State: AB4q+uEggBiKTSn4D7BxwUUwpGrHWqX1d7fTH/qvtsD5libBzljtm8nV
	bSC2fSvPU4IogVSoUuvPPeWHXdU8SpFG0tLZP3pmLJNKH8fIRYutnt4g63Ji3aPNO1LC0crTO7F
	EXLJ50A90Dt2pMC+QX4k8x6dsS6+THew=
X-Received: by 2002:a05:6402:2750:b0:6d0:c97d:342c with SMTP id
 4fb4d7f45d1cf-6d3012f3afdmr3468678a12.45.1798025449759; Wed, 23 Dec 2026
 03:30:49 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222114623.154272-1-rich.varone271@gmail.com>
In-Reply-To: <20261222114623.154272-1-rich.varone271@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 20:30:37 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_zOtJbt5-tcYR+qd4E6OKr8AXUj+ArLenbQ3kos2jSFQ@mail.gmail.com>
X-Gm-Features: Aa3M54pVgv320C1CS4tIom6dOty76AHnY-LiQOjcTHxFHqYohrd0uVcAIyJQRmY
Message-ID: <CAKYAXd_zOtJbt5-tcYR+qd4E6OKr8AXUj+ArLenbQ3kos2jSFQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: map all extents if the first one has a single cluster
To: Richard Varone <rich.varone271@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ernest.borowski.git@proton.me, 
	ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 8:46=E2=80=AFPM Richard Varone <rich.varone271@gmai=
l.com> wrote:
>
> truncate() to a smaller size can replace data that the file should keep
> with zeros, although it returns success. This happens if the first extent
> of the file covers exactly one cluster, more extents follow, and the
> runlist is not in memory yet, for example after a mount. Extending such a
> file fails with EIO, and a write() to its second cluster with ERANGE.
>
> Such a file is valid: when its MFT record is full, its mapping pairs
> continue in other MFT records. ntfs3 made 14 of them in a test with 140
> files that got hard links and then grew by one cluster at a time.
>
> ntfs_mapping_pairs_decompress() ends the runlist of the first extent with
> an LCN_RL_NOT_MAPPED element if more extents follow, but only if
> highest_vcn is not zero. It takes zero as "there is a single extent", but
> zero is also the highest_vcn of a first extent with one cluster. The
> runlist then ends with LCN_ENOENT after that cluster, so
> ntfs_attr_map_whole_runlist() skips all other extents and still marks the
> runlist as fully mapped. On truncate, ntfs_rl_truncate_nolock() extends
> this short runlist to the new size with a hole, and the hole is written t=
o
> the disk in place of the clusters of the file.
>
> If highest_vcn is zero, use the number of decoded clusters and the
> allocated size to see whether more extents follow. If so, the runlist of
> the first extent now ends with an LCN_RL_NOT_MAPPED element.
>
> If the other extents are missing on a damaged volume, that element stays,
> but the checks at the end of ntfs_attr_map_whole_runlist() and
> ntfs_read_inode_mount() skip a highest_vcn of zero and take the runlist a=
s
> complete. Make them refuse it if the runlist is still not mapped where th=
e
> next extent should start.
>
> A highest_vcn of zero can also mean that it is not set. This is accepted =
as
> before for a single extent of several clusters that covers the allocated
> size. Refuse it in two cases that gave no error so far: in a later extent=
,
> which can never end at VCN 0, and in a first extent of several clusters
> that ends before the allocated size.
>
> The problem was found by an AI assistant (Claude) that looked for the
> cause of a failed stress test. It also wrote the fix and this message.
> An automatic review by sashiko-bot found the gap in the two checks, and
> Ernest Borowski pointed out the two cases with a wrong length.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>
Applied it to #ntfs-next.
Thanks!
