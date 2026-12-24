Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122727;
	b=MUXMPqqk8Y6eVxsYBwQOh7En647ToBbeuNyjZt8kwfTLDDads6nArG6Iy9hYwnyYXScs
	 qhvuKTUtNT+xXo7fpmIjE6JPRnIg8qKO3Pf8OQGG7+YyaU/uilWxRW8HOveJiYXjlc2Vm
	 xSJsXjWao11NsmRsSsYv9vjOSFQPBWeWb9ME64byDoRwJ1zGVR1fUWAxAcxTGlkr8Dn9D
	 A+uig6uugs2q1dLeHD4cAaiNJUC90DpOwqVcV7/4xEIFLFUNPeOZTZ46qLpX94aY4N/+e
	 HSZ3BoKfbFbiFHi0+D1JcPNYG7nndiOn1N7Tk0leVrK1sRohf/9/RuJjLIeFBMgHv+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122727;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jxIAiQMM89dYKpoEf7Ur4f1Bad4RHnUVZGeNukK7BFE=;
	b=VD7uMRMsB8N2OEkHaVCJyHiH++R5Rz2MYYR3mTDfgS36kGuUMg7KDWpD364WRrhgfAyn
	 PjlBH+X1hHGf5mGUU9i6N6V2RGAmGoRwqOBmqZXz4KpRB92evDEW/cI+SaAL150OsYNIV
	 TcLPvddi4RoUgmkUo46Lvd0OsaE9YTv/Wd83V0UV/o6Mj926gWpBK2ZCkuWsAW6o0H4GS
	 pkKp2eB2i36vh2KosDkLJ9clzyzLyukXaJrXz2i82gZfpqNt/7CLpvBR7JG6+y3wOHJhw
	 WA6fnV1P9Br5YQbQV2Dexn9KcFHFjR+AVtHN2wNBnKCMoHA6YqKtjAagIlafR2dGSYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbYsUC7n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A63606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 14:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbYsUC7n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3D901F000DB
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 14:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798122726;
	bh=jxIAiQMM89dYKpoEf7Ur4f1Bad4RHnUVZGeNukK7BFE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UbYsUC7nON/c4UBa7W7Km1AzRRFfvoHdGZaV3byLDah3p8gRmWgPZtKCCICIuDmLy
	 cLAD1ty5kfWoOPcM0DQX0HAJz9zYCxyIFWTcHn2Yu3JhW5TNPraaOvbp+aZHj8WvLj
	 +13hCu/glLRc+0hihgkMVqEb8oIcKNdKcpANLAEvgin1Y/oId7tgzxucrUBdL1rX/1
	 9Fl12Wp4YSQc3DpU12QJ4BjYpUGl5UdImLHYjzhrjX2D/lGgZJBnMY/bWd2HUO4IAG
	 Z3vNT6APitqXYLY+Zz30ZqvVoSot+DLPbvWhNzxduXm1rUIJxM75hqPErwZv1RrZ9Q
	 pHS683RpoImOw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c521de65d01so410107566b.1
        for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 06:32:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFu9e0eftE1qGOCriUpmsIksZwayKJbIDOvgoi/pxKw99QLnNnhrdM5kyDfxJ2n37ZXjZP6@lists.linux.dev
X-Gm-Message-State: AB4q+uEyq1CLORxZyzpBK0CNt5JTC99rPS8IyirJkYxPiB7xD00sUlOC
	hc+cUT22lNG4ejiCh1xq3pbiVxTfjJQWuO1+AbmMbL1mTW3KEtBrhUHz28+yUm43nXjPcZ3J9ry
	pxYv+zLI7kxU5u/Dr9CB+T6zGlTqQRY4=
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id
 a640c23a62f3a-c59ea82c1dcmr593125466b.33.1798122725250; Thu, 24 Dec 2026
 06:32:05 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223073133.3473628-1-rich.varone271@gmail.com>
In-Reply-To: <20261223073133.3473628-1-rich.varone271@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 24 Dec 2026 23:31:53 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-FTYRLBj7apXk7H7BAUWtTzFjjV5xfRVkLttk-su66aw@mail.gmail.com>
X-Gm-Features: Aa3M54qbmVTRt_QgSPbcyR7FkGmXYfFwGwX1_Y4vM4D3ZkVO_CgfSq44Cd46a0I
Message-ID: <CAKYAXd-FTYRLBj7apXk7H7BAUWtTzFjjV5xfRVkLttk-su66aw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: accept old mapping pairs in an attribute that ntfs3 emptied
To: Richard Varone <rich.varone271@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:31=E2=80=AFPM Richard Varone <rich.varone271@gmai=
l.com> wrote:
>
> Writing to an empty file and extending it with truncate() can both fail
> with EIO, if ntfs3 made the file empty. The kernel log then has "Corrupt
> mapping pairs array in non-resident attribute.". Reading such a file
> works, and so does deleting it. Deleting a named stream that ntfs3 made
> empty fails with EIO too.
>
> When ntfs3 truncates a non-resident file to zero, it sets highest_vcn to
> -1 and all sizes to zero, but leaves the old mapping pairs in the
> attribute. It ignores them when it extends the file again.
> ntfs_mapping_pairs_decompress() accepts a highest_vcn of -1 only if the
> mapping pairs are empty too. Otherwise it decodes the old ones, finds mor=
e
> clusters than highest_vcn allows, and fails.
>
> Treat the first extent of an attribute as empty if its highest_vcn is -1
> and its allocated, data and initialized sizes are all zero, and do not
> decode its mapping pairs. Their clusters are free and can belong to other
> files by now, so they must not get into the runlist. The mapping pairs ar=
e
> written anew when the attribute gets clusters again. If any of these size=
s
> is not zero, the mapping pairs are still decoded, and fail as before if
> they do not match highest_vcn.
>
> Windows 11 (build 26300) does not accept such a file either: opening it
> hangs, deleting it fails because the file is corrupted, and chkdsk /f
> deletes the attribute. ntfsck from the ntfsprogs-plus git tree reports it
> as "Empty $DATA still encodes cluster runs" and can repair it. This check
> is not in a release yet.
>
> ntfs should still accept it. The attribute is empty, so there is no data
> that a write could damage. ntfs opens and reads the file without an error=
,
> so users only notice when a write fails. The file needs no repair first: =
a
> write removes the old mapping pairs, and ntfsck finds no error after a
> write or a delete. After a write, Windows 11 reads the right contents and
> chkdsk finds no error either (4 and 64 KiB clusters). A fix for ntfs3 has
> been posted, but it does not change files that are already on a volume.
>
> Tested in QEMU on x86_64 with KASAN and lockdep, on files of one and of
> many runs and on named streams, with 4, 16 and 64 KiB clusters. Without t=
he
> patch, writing and extending fail with EIO, and so does deleting a named
> stream. With it, all of this works, the contents are right after a new
> mount, and no cluster has two owners.
>
> The problem was found by an AI assistant (Claude) that compared what ntfs
> and ntfs3 write. It also wrote the fix and this message.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>
Applied it to #ntfs-next.
Baolin, Let me know if you will add a reviewed-by tag.
Thanks!
