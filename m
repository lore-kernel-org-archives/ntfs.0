Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080504;
	b=jcTKssa8h5pnL33mz5VCLOuHwgEj75ZmZQK/3xzA8HfQ/NhsV0l9WhuoM5pxIdX8CfWv
	 sgQxCHDIYPWq8lCNPmBRzeFSNbPqY5XHtYgQmZQwUoyK9ai8Sxbt65nh7yPQuYXJQcETl
	 FgCR1KtygD4x+EZVCC6qK/ddXTuwdR3bbaai2qLhbl3jJednqJmPwlZecexkJTp9Re5dn
	 5IooHMTPuMpytCctlLloKsQUEvYpZngGIEF1Eohr1O6UplOSHuVbiu/aB5j/Ny8TyA+vw
	 mSwQNPPnCMLIbSx+gU+oDrKgruX2DVnO6LKMLW2ol/8dB4peHS9EohT6pJBetYG6H0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PTbGxqcTN4zsm9gR3qN8q+SNna6YDf4A7f9B1pf8FAk=;
	b=3VcN3wOz0n1m2EA0FS2RHT9AQfj5Q5bBqPofxL0De/3JPnauQFx4ifDBB+ZNtC9R+1Y3
	 y+pOBLgxNUxgR8UgZMxdPCfvuxB9B+2dSlSeJPExmQOfO1XcHhwwAIVLSC4QR959I7iHn
	 O2uJBpahlZuWekdjOGlmcGlfmUSdsYYr8KlJ00KSbY+OSoc2LC5RsTZtif8RTDtm1tY7i
	 ciGDJ4QzJv5jIP8Q8ttm/eUh+H3RhJF/U0V8SYeT+plb2NKdV6vLlE+ewPGRSC+WxdgC5
	 VaCTwyCh84/NdReuXcnuUcDcMrgQyJbPcD6U43PvyZJ3FQL3kAFgWWCGwe3MFcJMspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dS+DGQvf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0978A606A334
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 02:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dS+DGQvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7BE11F000DA;
	Thu, 24 Dec 2026 02:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080503;
	bh=PTbGxqcTN4zsm9gR3qN8q+SNna6YDf4A7f9B1pf8FAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dS+DGQvf9E1RaTt4cXUguLgl3NYqFo1SzAclCgGwelXeLYwVyBVNDlsf5lCYX0dJ4
	 KjuMiirFllIhCAsmkAi5FVHB2GTaIpBy2UcUXpXEVilahxDD92CpwfbgnxA0hjrqrI
	 RdnQUheMm152dMgQ8z/2pR5Jrr0SiG5L4TGGJB1dTGtjEWvtnGpKvJgmyGiN6ZwfWO
	 yjJjDiuGVnZQY9mxdNoTtpwEOJJBR9/bObcYQRlI9iWt4hI8E+Ykdp52mQ575pwDDc
	 SUCXcBUQ3O6d6+DL6NjzFfwlJHUB9tF0Khlh+uE2zBIUn1B2CdLMtD4pRoj72pp+hf
	 oBtMZJ8QDO5PQ==
Message-ID: <sashiko-outbox-286781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: write $LogFile runs directly when resetting the
 journal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyunchul Lee" <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224023438.2840822-1-hyc.lee@gmail.com>
References: <20261224023438.2840822-1-hyc.lee@gmail.com>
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
Date: Thu, 24 Dec 2026 02:48:23 +0000

> ntfs_empty_logfile() resets the journal by dirtying block device
> folios for writeback. To find each folio, ntfs_bdev_write() narrows
> the physical page index to pgoff_t. On 32-bit systems with 4 KiB
> pages, the index wraps at 16 TiB and can select the wrong folio.
>=20
> Readahead and ntfs_read_metadata_folio() also read journal data
> that the reset immediately overwrites with 0xff. Only the first
> cluster write is followed by an explicit wait for writeback, so
> later write errors can go unnoticed.
>=20
> Write each run with bios using 64-bit sector numbers and a single
> page of 0xff bytes. Wait for all bios in each run and flush the
> device before marking the journal empty. Keep the volume read-only
> if the reset fails, even with errors=3Dcontinue.
>=20
> Fixes: 5218cd102aec ("ntfs: update misc operations")
> Reported-by: Victor Probio Lopes <victor.probio@gmail.com>
> Closes: https://lore.kernel.org/linux-fsdevel/CAJMVJtSLXcMaejzfGxAgm3FftJ=
xwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com/
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224023438.2840=
822-1-hyc.lee@gmail.com?part=3D1
