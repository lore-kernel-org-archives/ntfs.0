Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498881;
	b=KICf5B566r7+uTwx5ObhaN4B/MdTev/G8FUhCyBgVbpZ3cpi3GAN8Rsex/GmOZLYDv50
	 fliISjabqfmw3zUv/siVH6qQO2fKsBvF96u79GpFezXSBet8rQ5sHh4mZxdcJ6cz5pQcE
	 ACD2HUXVMN11mzwMIE5oFHiqghurlgN+pEctOAaFlGdE9eiJF7Axf+A/czH7OACIQ6V5l
	 Yeh4kHOp9jJrXDQHoCA4XlP81ksWsph2a8kFc+0vAu7tc7eCb/5kgvXnpA9vcutFjm8Yx
	 lXWxMpDLNfK0pp/iRR22SrxtxWbW8pIEMnqJffDoNkGFA7Wdx/LpZusYbtuNulhQcTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hqGA5UrCTH9GHFnESm6vz5lLkrR2+io6bxRLXUWyiH8=;
	b=xIg3UVb+8+e4YJWa35u6eyUQu5lxNpYuJeclm3VFm0M4MpgNEjIvbhiBZ364Bl4T9gFU
	 InyJ0IgqXans4io83A+nyQynLkRvD7i0lnfG3jr4e+8UQ9iluyYOQLfSsEFHZ/BIvvBtZ
	 yAOyP2Bw5TKyLQPvrqFrY4e3iLjyhkZ7e/1JscidY3J6LqnPNUYlsjidPjAMzvehPFzl4
	 AMDf3N6OsQanRZ4+2un7lZiMOWBpL3HoGzKhoYL3aaEYfuiN+2JL4xhe0oyGOh8skb49S
	 751NTQCTPmIVXcaaqb1qBSEVZ1GjlhxEUDdUqs2ExDkVc9FYbqKkpfBJvfVjpvwc55g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4JWeDu+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300D0606A32D
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 09:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4JWeDu+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2F6A1F00936;
	Thu, 17 Dec 2026 09:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498880;
	bh=hqGA5UrCTH9GHFnESm6vz5lLkrR2+io6bxRLXUWyiH8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d4JWeDu+N5BWFVvNduS2ss5QWXpsEZ7WqZUsrxJqpWb9RHEgiuW4HiHzFOeD3lfFq
	 kSZs13x5PMJS76lbP+/wZgqAHW/TkbZajjCeEoPxuepHRU5mxUJFgIDdeemr2mSJzS
	 LlrzaEHjiyt0ZW/ErUKr+SXQ2/qCua+FmgXk4nKRtBKIi4v4BB/japuiQu1JHKpw1N
	 ohNwBug+eQZmLQn/aj96HK68wawKkbmD8HjdAHNcO1/EAntHC2SzbtdfTaMjaq6+41
	 +/x/avPGwixQDAxpe16b0EPOMvDCCAxhwSl2TgKkhvuYgaX5ZMBPObs17RN8u43HbM
	 wFaEs5OZz7hrQ==
Message-ID: <sashiko-outbox-274872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/7] ntfs: update the in-memory sizes under the size
 lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261217085822.1713956-5-zenghongling@kylinos.cn>
References: <20261217085822.1713956-1-zenghongling@kylinos.cn>
 <20261217085822.1713956-5-zenghongling@kylinos.cn>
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
Date: Thu, 17 Dec 2026 09:14:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: split size_lock critical section in
  ntfs_non_resident_attr_shrink()
--

commit 349d3a77cd4732d284c2e03d5644c1d68cadf313
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: update the in-memory sizes under the size lock

This commit wraps runtime updates to in-memory data_size, initialized_size,
allocated_size, and itype.compressed.size in ni->size_lock across the NTFS
attribute, EA, file, index, and inode paths.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index ced5665ccc0f6..1985eb39b95bb 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -4616,12 +4634,16 @@ static int ntfs_non_resident_attr_shrink(struct n=
tfs_inode *ni,
>  		}
> =20
>  		/* Prepare to mapping pairs update. */
> +		write_lock_irqsave(&ni->size_lock, flags);
>  		ni->allocated_size =3D ntfs_cluster_to_bytes(vol, first_free_vcn);
> +		write_unlock_irqrestore(&ni->size_lock, flags);
> =20
>  		if (NInoSparse(ni) || NInoCompressed(ni)) {
>  			if (nr_freed_clusters) {
> +				write_lock_irqsave(&ni->size_lock, flags);
>  				ni->itype.compressed.size -=3D
>  					ntfs_cluster_to_bytes(vol, nr_freed_clusters);
> +				write_unlock_irqrestore(&ni->size_lock, flags);
>  				VFS_I(base_ni)->i_blocks =3D ni->itype.compressed.size >> 9;
>  			}
>  		} else

[Severity: Low]
Can the updates to ni->allocated_size and ni->itype.compressed.size be
combined into a single ni->size_lock critical section?

Only non-blocking checks sit between the two locks, so releasing
ni->size_lock after updating ni->allocated_size leaves a window where a
reader can observe the shrunk allocated_size alongside the stale
itype.compressed.size and adds a second lock round-trip.

Updating both fields under one lock and saving the new size in a local
variable would also avoid reading ni->itype.compressed.size and
ni->allocated_size outside ni->size_lock when updating i_blocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217085822.1713=
956-1-zenghongling@kylinos.cn?part=3D4
