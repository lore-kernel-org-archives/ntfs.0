Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012804;
	b=iroaELEWotdJi2eOf4MHECcpCC/DNyyHxNy9xjPo+fsIhlDEUIUVQ/OfglLc4cVkoVCu
	 vUvvDkjpgNIr4PBVc4voDLADRTwDGr5DI1ZcxMHI263XvoMV35FVS7HHWOe8WIECjpMeA
	 S5MrL6Yg2BLof35Xr/NpGSw3TkePJCo4IWD6W7AV72ZK2GT5ijt82tbRy7Ed1CDrQxUdi
	 egu2xn55v3akz7SY5U++9KZObItaAm8r1gPSUYXKb7fgjPa56KEMlMbV0GLPb2my+v1el
	 4Wx5W7b3RLEAspydmzyYShRh2qseVrKWhRp6XafGBKQ9qeKPY4LHQUk+OoOwrEjDDmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qL+ZdqgXTegUJDF0QtX1EhM08YbeROtdeNdwWQVcLcM=;
	b=OjLTSUXg+B94o6KGFxe+Mk9lGJQgOd5CFcqjTpuQw94d2G4qvyoZsUVlAOUypjYLZ7v0
	 TWgnqURV5Ou+dF+SK7XiMsMBi7fvBGrNDug+sm/2L2eJo+dcGHAcJhYpjhWSiZcSTTulT
	 Yn/CrW1ijugJ/WUh06bZITclz2hIoYpKrCIxSjkMIREnjiiBV4unhVYl1QqqkhNK1a79W
	 ESK0Ju9YjIDlrmsCJeYrIgIS/ff7CHQxbT9NMk+A3ZmmCMnJJCVEsAdKIuMh+VD9zI1qY
	 YmaGjwjg43pa+/MwDU4l4uLfMxUpKc6WVvqLc/1gzY+fytyjiWos58q4UxDElCZBWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VsJ/KoH5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C41606A31D
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 18:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsJ/KoH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0A191F01562;
	Fri, 11 Dec 2026 18:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012804;
	bh=qL+ZdqgXTegUJDF0QtX1EhM08YbeROtdeNdwWQVcLcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VsJ/KoH5/cp6JVZSURyOh7843GxWEwKPWlXSemHANLQaJCwFhXVQpswsGG8xCx7qT
	 LdD2G5V5ypkbldDNhDokI/+hc5zjXTNa0UuLg9u3TGzuNoLAcYhjHZ7Hm0zqZ5m9ku
	 0ljQ0zJKbxZtOxfULvknoJEp/BFLpY5ILm4Y+Pxb+2uU9ZfsfUm3Hz4gGP3sM/4xBf
	 gx35Ib+fNGNm78eZ1cj9nLHaJL4fFo1R9V4kTOMvX1Ufz1BBWGFyUfbmq0hE/iM5V7
	 ylUXuUMLXfh+OTXz8SWCQQxGzONfZcDSFTbXwyz3E5QvaO0YazHy3ydrAaPYCN8sR8
	 IODdN30sSQwkw==
Message-ID: <sashiko-outbox-264250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] ntfs: allocate and write a compression block run
 by run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-compress-fix-v2-1-58a968045aa7@proton.me>
References: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
 <20261211-b4-ntfs-compress-fix-v2-1-58a968045aa7@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:13:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: per-run submit_bio_wait() serializes writes in
  ntfs_write_cb()
--

commit b1494788b6c3938dfbcfe4d046629f700e1ba3a2
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate and write a compression block run by run

This commit allocates clusters for a compression block across multiple
runs when free space is fragmented and writes each run to its allocated
clusters in ntfs_write_cb().

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 688d13239a8fb..15c5bb6624024 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -1431,34 +1479,46 @@ static int ntfs_write_cb(struct ntfs_inode *ni, l=
off_t pos, struct page **pages,
> =20
>  	new_length =3D ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->clust=
er_size));
> =20
> -	rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
> -			false, true, true);
> +	rlc =3D ntfs_cb_cluster_alloc(vol, new_vcn, new_length);
>  	if (IS_ERR(rlc)) {
>  		err =3D PTR_ERR(rlc);
>  		goto out;
>  	}
> =20
> -	bio_lcn =3D rlc->lcn;
> -	bio_pos =3D ntfs_cluster_to_bytes(vol, bio_lcn);
> -	bio =3D bio_alloc(vol->sb->s_bdev, DIV_ROUND_UP(bio_size, PAGE_SIZE),
> -			REQ_OP_WRITE, GFP_NOIO);
> -	bio->bi_iter.bi_sector =3D ntfs_bytes_to_bio_sector(bio_pos);
> -
> -	for (i =3D 0; bio_size; i++) {
> -		unsigned int len =3D min_t(unsigned int, bio_size, PAGE_SIZE);
> +	done =3D 0;
> +	for (rl =3D rlc; rl->length && done < bio_size; rl++) {
> +		u32 run_size =3D min_t(s64, bio_size - done,
> +				     ntfs_cluster_to_bytes(vol, rl->length));
> +
> +		bio_pos =3D ntfs_cluster_to_bytes(vol, rl->lcn);
> +		bio =3D bio_alloc(vol->sb->s_bdev,
> +				DIV_ROUND_UP(run_size, PAGE_SIZE) + 1,
> +				REQ_OP_WRITE, GFP_NOIO);
> +		bio->bi_iter.bi_sector =3D ntfs_bytes_to_bio_sector(bio_pos);
> +
> +		while (run_size) {
> +			unsigned int off =3D offset_in_page(done);
> +			unsigned int len =3D min_t(u32, run_size, PAGE_SIZE - off);
> +
> +			if (bio_add_page(bio, ws->pages[done >> PAGE_SHIFT],
> +					 len, off) !=3D len) {
> +				err =3D -EIO;
> +				bio_put(bio);
> +				goto free_rlc;
> +			}
> +			done +=3D len;
> +			run_size -=3D len;
> +		}
> =20
> -		if (bio_add_page(bio, ws->pages[i], len, 0) !=3D len) {
> -			err =3D -EIO;
> -			bio_put(bio);
> +		err =3D submit_bio_wait(bio);
> +		bio_put(bio);
> +		if (err)
>  			goto free_rlc;
> -		}
> -		bio_size -=3D len;
>  	}

[Severity: Medium]
Does calling submit_bio_wait() inside the per-run loop serialize writes
for fragmented compression blocks?

On a fragmented volume, rlc can span up to 16 runs per compression block.
Waiting synchronously on each bio forces queue depth 1 and multiplies
per-block write latency by the number of runs, instead of letting the
block layer issue them together.

Could these bios be chained with bio_chain() and submitted with
submit_bio(), with a single submit_bio_wait() at the end like
ntfs_bdev_read() in fs/ntfs/bdev-io.c does?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-co=
mpress-fix-v2-0-58a968045aa7@proton.me?part=3D1
