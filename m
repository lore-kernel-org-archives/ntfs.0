Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011743;
	b=HbMIleGu5ZevjDeUZXuA7OZEs09g/OK4Ki5BX3XajTfyKoUFRxfyuiHU+Mh4ikZqL0LC
	 0Gbb8q46QYICkSMlrHWZL60sQ/a6kA0iwBPbahWt8kpZbAdp3UJ+eFFbajjivoFkfEG2+
	 Hu986uVr9Ngid1yozQXlwuW59+Pnp+2QW57o7STwVn4hJsbx4MtF3JhfjWP6yLhbAgoHO
	 P1P+gsypQ6T6M4N5Y8sKWV2hHD52/FyAd6dQS8uxRNUju1tQRzU6g8S2vX2oHEgHMSXZS
	 nEvFR8QTY69aXpwKB56jAXgrWOd6jXyGl2HTKM2hWEW3kiTteGbZa/OuNQ2oqMxUKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/4aOHbM9XTaSj1jhVzXxl5iY8Vad7fGxTTKmHx3U5Bw=;
	b=GKHR2VpJGa788n8yykd0Yv8pGEtGNVamg3jsLN+l+PX4RD4WY8R2cGMyWXxtGY3iom+o
	 KCJR+Fe4xG+Zn3imnNa9FFkNIBzHzp0DdbGAMO7c332cnDWPvAhfRJGVUqDqXorpHKikP
	 IPTvzFC6irvXubIs+b1BRAeIah4cniPlmUPRMXjIkpB64evHRz3xZHn1VPQk/uwDb3ary
	 fdSdJmJ3KeJg+D5PCM9ka8AUiyy2VDnjaUTla8yJNB6GoVZspJ5E7b9kxw1deo+k/ctlN
	 /TSpINuQh5MQkwXTwQ2aPSElqy1x7Ln5loNPJvmuKdpTKG/TYpb9qk+Mg23PASvbagA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCFrobzg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FAA606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCFrobzg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BDC51F000D9;
	Wed, 23 Dec 2026 07:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798011743;
	bh=/4aOHbM9XTaSj1jhVzXxl5iY8Vad7fGxTTKmHx3U5Bw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PCFrobzgAX+b/0cGzCyifGMguTFq6GEHjJw3o3mKf8pbWn1pWBI7HcGu+jveqZ9jH
	 qg9nR5uKbAUoaBc5ZKwvqtM5jAaENm9fMpmxI+BwSaDAdYH1gtybazMD6sBcW/NSBO
	 3oNjFg+O1JDNqJkmYBeISF0yfkD5wOoSKu+4oWLdZ5xDbTk1VsljRYPSwtt+X+U9dk
	 nIbarCV7XhB+uVoDmAZOK7AGnECtAf6A1vXVlZyD+hiZvACgP+7KG1pecDERNQCg/Y
	 lZ8jgW0aFOUWPx6qFF76tvx3ZGM1xoJwfPFQqAyPEHSHvvbIwcuJvH9MlIKa2Oilpj
	 IPe9fG/87bU5A==
Message-ID: <sashiko-outbox-285738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: accept old mapping pairs in an attribute that
 ntfs3 emptied
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Varone" <rich.varone271@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223073133.3473628-1-rich.varone271@gmail.com>
References: <20261223073133.3473628-1-rich.varone271@gmail.com>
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
Date: Wed, 23 Dec 2026 07:42:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: Fixes trailer cites wrong commit for fs/ntfs/runlist.c
--

commit 0e48847488e5d1557cfc6b42a8febe534bed75fc
Author: Richard Varone <rich.varone271@gmail.com>

> ntfs: accept old mapping pairs in an attribute that ntfs3 emptied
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
> mapping pairs are empty too. Otherwise it decodes the old ones, finds more
> clusters than highest_vcn allows, and fails.
>
> Treat the first extent of an attribute as empty if its highest_vcn is -1
> and its allocated, data and initialized sizes are all zero, and do not
> decode its mapping pairs. Their clusters are free and can belong to other
> files by now, so they must not get into the runlist. The mapping pairs are
> written anew when the attribute gets clusters again. If any of these sizes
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
> that a write could damage. ntfs opens and reads the file without an error,
> so users only notice when a write fails. The file needs no repair first: a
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

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit 495e90fa3348 ("ntfs:
update attrib operations") only touched fs/ntfs/attrib.c, fs/ntfs/attrlist.=
c,
and fs/ntfs/compress.c, whereas this patch modifies
ntfs_mapping_pairs_decompress() in fs/ntfs/runlist.c.

Should this instead be:

  Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223073133.3473=
628-1-rich.varone271@gmail.com?part=3D1
