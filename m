Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945933;
	b=tGB9MtC8nNAMPUoBLegjcxYY851remN0G2FIFoYj5kppDfWGyrS+WiOGW1zuOt//lMGa
	 RoFiwSUHDLUK48GFK5tmOyMeUlM3LjBR8RPKBwV/w812i6Gyx+CQUBxVX/p5Mt8aTms4t
	 HL4/ulblLvwFl7jVvSIoi0DwvHROO3G496Wu4rxJYfI4DlCBZKNbh7MfQeKgdfMpDIsyz
	 qLBPMp1g3anQ+99C4+RtikZboU0Txv3LCzOB1EG5GpVFvsYaRSv4a+2sCR/dKUUeRvkrk
	 nQPeTBp41Pfp8by/+/W6Z8vWgPvF+gc28j4w5RUNmJyX40uK6kqz83gwBXK1N/RakcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IUtt1x/TzNm3EDJo+PanmE1qdlLSj99FOOt2McrggQs=;
	b=hZXptLC5RFmkfRymus3qB/NsZoD/X+X0AOfX1/fI7RKsyLOK53iHh4OV1cQnCih5FfxC
	 q9aDr1Hd4UtvB9DoTEfFFXQoZy15YWlma6JEn53Z425eu0GzifXrXlwRIeVndCRLM/poJ
	 VL+H/JDSlpFFHR3fyLU6+XNFkpXbEs0DGDKJuNE8ZhbFPP+t5nZdH4GUrNIw6loYC77+r
	 zyoZRiNKwtJf/SANUDZaZEGYqhxoxyuaHr2Bs9TGv4Gh0t107Dm8omloXk6Xq0EIGyMS1
	 iNbV3FuL+3Jf8TVYiX9DnNUXJPZ10hPXNJwoaMaPp/63j3jOveTMGJxkP5V5/ZyGg0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjuyKe4Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD2B606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjuyKe4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ABAD1F000D9;
	Tue, 22 Dec 2026 13:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945933;
	bh=IUtt1x/TzNm3EDJo+PanmE1qdlLSj99FOOt2McrggQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jjuyKe4QMPk32f1JEhKV/nGApsS6otYuhmWu5zZCJb+VQNqo5Eiwhvcuq/D0OdEk3
	 qvBO1f3ba/1zO3X2CGjA1GE6b1JEjosYzLLEoyYZ63e5RtrDGGEwrmUJf6LuHeqvum
	 pRKvUCaih1u56A/UfNqJ72IQJHjsmadspoc68FRNlePjkGKKw0Eqh0Xz7+aXfUoUeM
	 2TJXVpCPSJ9DyAE00nOnpbBz85Q73pJose5oScQ4vXD3EkAH7d/PJc0wlDiIQ2nuTM
	 SF+xcGfD0HrxsENuWMT0p7+VW1C6Gqh55S3WGfYxFDhtPe4l1REJtLPkktQnHFD0JN
	 xXDMwsqwbTQ0g==
Message-ID: <sashiko-outbox-284384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/14] ntfs: restore the runlist when a hole punch
 cannot be written
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-10-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
 <20261222-b4-ntfs-compress-fix-v7-10-f530d07951cd@proton.me>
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
Date: Tue, 22 Dec 2026 13:25:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: redundant full-runlist kvmemdup() in
  ntfs_attr_replace_clusters()
--

commit 785e43af8af37c215bf0e026b16ad2f9fed36b44
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: restore the runlist when a hole punch cannot be written

This commit converts ntfs_non_resident_attr_punch_hole() to call
ntfs_attr_replace_clusters() so the old runlist is preserved and restored
if updating the mapping pairs fails.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index d6523785399ac..f22915b613b59 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -6150,45 +6147,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs=
_inode *ni, s64 start_vcn, s64

[ ... ]

> +	len =3D min(len, end_vcn - start_vcn);
> +	ret =3D ntfs_attr_replace_clusters(ni, start_vcn, len, NULL);
>  	if (ret)
> -		ntfs_error(vol->sb, "Freeing of clusters failed");
> +		return ret;

[Severity: Medium]
Can the full-runlist kvmemdup() in ntfs_attr_replace_clusters() be avoided
now that it is the only caller of ntfs_rl_punch_hole()?

ntfs_attr_replace_clusters() duplicates old_rl with GFP_NOFS while holding
mrec_lock and ni->runlist.lock only because ntfs_rl_punch_hole() frees
dst_rl.  ntfs_rl_punch_hole() never modifies dst_rl, and
ntfs_attr_replace_clusters() already frees old_rl itself on success.

This keeps three copies of the runlist live at once (old_rl, copy, and
new_rl) and adds full-runlist allocation churn on every hole punch,
including per-block zero writes in ntfs_compress_write() -> ntfs_write_cb().
On large or fragmented files, this raises -ENOMEM risk and slows writes.

Dropping kvfree(dst_rl) from ntfs_rl_punch_hole() and passing old_rl
directly would eliminate the redundant copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v7-0-f530d07951cd@proton.me?part=3D10
