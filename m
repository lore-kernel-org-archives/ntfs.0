Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414049;
	b=4F/mgdIqVmzuPMfQ+1YafiyCwWQ2x7wOtJCLfyXzippR06fir7Aa7RP9ATAo531EPso4
	 rKePnNNElC3hMa7BAMsX1mnGTGisVlFUuTVbGECIBwvTb1IqY6thXJupL9pZUD9q5Akgz
	 nMlr/Wz+DJcXKdV9JvaKojo31KGshz8X8gdaxKCKDooRBLd/QIMuxewJvna606xNu8GAB
	 PE0IBQR0UoEyxTpAcvIitnnfGaEc5Db3RK9SbBD2auJDsPdAnMYnSZ3Aa+Y9jmPAvR1Hm
	 gyb9ajoNfX8hMf+3h7av2SJFIuMtyvoIbVXQVowbpHYbsZ38ZqOiAVv+Re1W1Vzw00A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FLF0iFZGmxr0Uimvqct5of956v5T2IvgfZTXjIYXfBs=;
	b=IfXibWDf04F4p9xWuRwKRZ4GRUWmqIaxKR8WipV7OZZHwuVjvGMZpSBhIFncT3jOmHj9
	 yTxzzqN72/QWJw+z8O46mMC/A21FlVS2Muk/3atl/T0vJhHuRdFeYLtJrJU7VHpklkixh
	 IWPt0aVkU1AG8NbZNxoEV2s9TLgIY0gRVy6563m8ODCxW3lKprrU5JtNbAls9kNisif3w
	 Vl3vkL+jNPIRQDv9zB41y9aJslCwHuCb6dFXrfVgiK1sOnDlP7+2gZ4R8z2wDc7qSv0ra
	 pYfu7j53bgiuPdPUfshSzQywhJFrLXEgADXnVB77z/61IOKS73YEE0ASXN75eWwNVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcQ9d6SE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B987B606A31F
	for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 23:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcQ9d6SE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D84D1F000DA;
	Sun, 27 Dec 2026 23:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798414049;
	bh=FLF0iFZGmxr0Uimvqct5of956v5T2IvgfZTXjIYXfBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lcQ9d6SETmGiNE2TxmhvpYASQjf1bDs4YmQJIsKtweCIvVDgPhmy4KLSsV33l53LT
	 2gzf1GPd2Pt/wFFScOTwQSEXDmGZpV9VQFmN9Lx/iASw7bsIUeAdtz3YolmlQ/aejL
	 jS8cbkQlf+TewBIHBr0OMdDR+leO73X49kPDdcGMGM+2anZrz5zwU4WKQ00r+OoeuE
	 b5AzaY5WjzaCCM2+CFgG6CcotXovWgS5ecrEBruxP0VecX6gPjaeD41o5d6z219Fma
	 8tifVZnOmWLSkJTHeHZa9qoeQ3U86DNVHWIkk6Spmr027qXb5ChGBt9tYrSUsXifDI
	 ZFpUEVR43aM/Q==
Message-ID: <sashiko-outbox-289873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: use ntfs_index_iget() for index allocations in
 fsync
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261227231350.1956508-1-wahidzk0091@gmail.com>
References: <20261227231350.1956508-1-wahidzk0091@gmail.com>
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
Date: Sun, 27 Dec 2026 23:27:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: wrong Fixes trailer citing 3f11c48d4f94 instead of
  ae6985a0d20d
--

commit e36b788776fb05f1a1ea15499a4802b37d570275
Author: Wahid Khan <wahidzk0091@gmail.com>

> ntfs: use ntfs_index_iget() for index allocations in fsync
>
> ntfs_file_fsync() walks every non-resident attribute of the base inode
> and gets each one with ntfs_attr_iget(). A named stream of a directory
> uses the same file operations, so fsync() on it walks the directory's
> attributes, including $INDEX_ALLOCATION, which must not be passed to
> ntfs_attr_iget():
>
>   WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
>   Call Trace:
>    ntfs_file_fsync+0x576/0x1290
>    vfs_fsync_range+0x1ab/0x2e0
>    do_fsync+0x42/0xa0
>    __x64_sys_fsync+0x32/0x50
>
>   ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
>   code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
>   4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.
>
> The volume is healthy, but it gets flagged with errors. With
> streams_interface=3Dwindows and errors=3Dremount-ro, an unprivileged user
> with write access to a directory can turn the mount read-only:
>
>   open("dir:s", O_CREAT | O_RDWR), write(), fsync()
>
> Use ntfs_index_iget() for index allocation attributes.
>
> Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

[Severity: Low]
Should the Fixes tag point to ae6985a0d20d ("ntfs: flush sibling
attribute mappings during stream fsync") instead?

In 3f11c48d4f94 ("ntfs: add pathname access for named streams"),
ntfs_file_fsync() still skipped the attribute-walking loop via
"if (stream) goto sync_volume;", so fsync() on a directory named stream
never reached ntfs_attr_iget().  Removing that bypass exposed
AT_INDEX_ALLOCATION to ntfs_attr_iget():

  Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during strea=
m fsync")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227231350.1956=
508-1-wahidzk0091@gmail.com?part=3D1
