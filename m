Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738543;
	b=qC2ewk6yUa2zHo+CAfPY/FVRhDNHnwoAwrvEBSPCjyjyqQfTAIp9mON95+WK2BPAViV/
	 9dmUh7TK5+L/PFbCy9ZjipOxyIKa3rr5wZRi71+fBjeOPkF5h9AMNR/IEulEsvU07P4HK
	 ris52f3qN91qgFhlQZWRSf85MP08BevAcnZ+qiKpX0rVNs9uHaP1HuBEpNn0K3y5LDwH+
	 ee+uBiv6i8OLSpTD4Dy45KjHtGIpXyOqJSV2VA7DpCZbT8a+sLFR81Wwiy8/FR6C+PWPP
	 DpwuozBDhlIH5wT6NqBw2XnGibx9er82DPWixhgKbsQRwJE6nDstMMldcIkHmxSGbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738543;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LTFG4GOqqIHg4rUJpEM4NOazW5w2eg6TUl0YRD1KOXM=;
	b=Xg7C7T888h6tGBCdUYfStAP1EjD5ir49JDJvU9FFGMDh8+/OQendXtZlQb1bWsJiitd1
	 3vfiN/gHlgpzFdkJMeLG2Ff7mVVe4K6W1TYKTasGmmzf4YPsBxJmbCkFaR2Z4bPQUWRZR
	 IvtFb7VeJjmj9A12VbbKdr1Oa7NNmBefJT6sRbPlv0jGguv/ZOh7OjBbW0ZdHVMGzKEs0
	 uYNDFgRardx6msyRVo33+GSDOb/mDomKtH6HBjnqel/QlCVaYxM6n3C0RIxgHbIWSiRxx
	 P8bouRZH0UevnWvqnmHfpydc7yX7uw0KSzLHrw+eLwe83GE42iLzTXoA3e7f8O5FDxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vzm4tTD/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA16606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 17:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vzm4tTD/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56181F000C4;
	Thu, 31 Dec 2026 17:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738543;
	bh=LTFG4GOqqIHg4rUJpEM4NOazW5w2eg6TUl0YRD1KOXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vzm4tTD/i2nKJ2JKuSt03JSF9QCClkpXwGveDOfd+zZbH7vnylJIkfFTFvSE9axnf
	 4DFZzYS7+4/U1X7XmpFr+adHzPcQ+38JJNSItw1JxXPedbXRMZUmb5P2b27CdZiy5u
	 sGT1V3zYIaZ905gNFeu2+LCvke+boiqJf5tZ4wSMs5Me0xwobj8OTEQ1lIt272FO0x
	 PJ5Qc5MNkwgKUlZYtNvkUoBZ2od1iJboz56YUGcylTS7B+fy7RoaBaudTWnIDa/gRK
	 vS3hCTeuap6IHV172OUdvuk58qDjTc/Ye6GUwwWQ3faNU8+cKgukfWFgI1XU14kAJ7
	 PpNUM3tapa5AQ==
Message-ID: <sashiko-outbox-294133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 14/16] ntfs: zero what a compressed write leaves
 before it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-14-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-14-42fb848c3f49@proton.me>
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
Date: Thu, 31 Dec 2026 17:35:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: unlocked read of ni->runlist.rl in
  ntfs_range_has_clusters()
--

commit 19d3b4a3692081f85c662f3304b68cbe65a4f613
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero what a compressed write leaves before it

This commit zeros the gap before a compressed write past initialized_size
by rewriting the partial compression block and punching out full blocks in
between, and updates handle_bounds_compressed_page() to zero past the
smaller of i_size and initialized_size.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 0f12beffcef2f..41ba492799535 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -1615,6 +1614,70 @@ static int ntfs_write_cb(struct ntfs_inode *ni, lo=
ff_t pos, struct page **pages,
>  	return err;
>  }
> =20
> +/* Return 1 if [@start, @end) has clusters, 0 if not, or an error. */
> +static int ntfs_range_has_clusters(struct ntfs_inode *ni, loff_t start,
> +				   loff_t end)
> +{
> +	s64 vcn =3D ntfs_bytes_to_cluster(ni->vol, start);
> +	s64 end_vcn =3D ntfs_bytes_to_cluster(ni->vol, end);
> +	const struct runlist_element *rl;
> +	int ret =3D 0;
> +
> +	if (!NInoFullyMapped(ni) || !ni->runlist.rl) {
> +		mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
> +		down_write(&ni->runlist.lock);
> +		ret =3D ntfs_attr_map_whole_runlist(ni);
> +		up_write(&ni->runlist.lock);
> +		mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
> +	}
> +	down_read(&ni->runlist.lock);
> +	for (rl =3D ni->runlist.rl; !ret && rl && rl->length && rl->vcn < end_v=
cn;
> +	     rl++)
> +		ret =3D rl->lcn >=3D 0 && rl->vcn + rl->length > vcn;
> +	up_read(&ni->runlist.lock);
> +	return ret;
> +}

[Severity: Low]
Can the unlocked read of ni->runlist.rl here race with a concurrent
FS_IOC_FIEMAP ioctl?

ntfs_range_has_clusters() is called from ntfs_compress_write() holding
only inode_lock(), while ioctl_fiemap() -> ntfs_fiemap() does not take
inode_lock() for compressed inodes and maps the runlist under
ni->runlist.lock:

CPU0                            CPU1
ntfs_file_write_iter()
  inode_lock(vi)
  ...
  ntfs_range_has_clusters()
                                ioctl_fiemap()
                                  ntfs_fiemap()
                                    ...
                                    down_write(&ni->runlist.lock)
                                    ntfs_attr_map_whole_runlist()
    if (... || !ni->runlist.rl)       ni->runlist.rl =3D rl;  <-- data race

Both branches re-acquire ni->runlist.lock and re-check or reload
ni->runlist.rl, so this only causes a KCSAN data race rather than
corruption.  Checking NInoFullyMapped(ni) and ni->runlist.rl under
down_read(&ni->runlist.lock) first avoids the unlocked read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-ntfs-co=
mpress-fix-v9-0-42fb848c3f49@proton.me?part=3D14
