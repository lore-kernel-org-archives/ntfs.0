Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025389;
	b=abuoX/TV6oEeH0ch3ZNL6/ZXpOCRRxI7ccrNlONLrI2QPwnIxyIl8OME5h4f2igX82p3
	 W+TMwM+nkLvqYETnLrkbmxTJJRSdLZD3TWWArEzpnA3x12a48LjoG8WysF6PLUwm+aKMF
	 hN0GzRp8HelUJeEcGtmrS2l0+N0P6VxO5ESJH3nUhhhqc6FMfER9ZJowxcHzwY/jDRqzi
	 5c7I28Ht1R9k+vsTLyUTzV+Z1WG/hZBYpIbm1k6T7RRrxxwx//ob5Xf+DlnzSMfr/Xd1G
	 F/j0hMfTMHEnyrhqGteYlD/NPHPHJTxxcsGYiFT3xfCE0KTniK0YzAcstvK3Qo0JhJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025389;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c4nLvIZBy78UbY54nf8PhLD4/3BtbbfCKNa6+ogX9VE=;
	b=Pf5pdgDV+es1wrbDFlMK/ICC9ed4MIPOC5VkuEu0OLh1HS1Tm61DJj3lbk6mDuBrE0Uy
	 9htt1Xd0xKDJZXXTW76t7aCBrkHtsuM5HOdSPXIE9tISyBQex2Myi7yGahOuNOj0SAhML
	 CUVMcOJ4u5r2RWiPEvhIdnQyqHskdW1oo5hajPb2lmwPHy2/qVdOVCaPECIFZA3Hs9H7E
	 NMNZrnEoWk+Wcz7RBMu9mUseOiEyftp0bYcwdTp5k95Fwf7LJVwuigCT7oGfXLMqd3fas
	 FYYq4O9us+saQ9SDC7RfjYDQTblQgSi/XVxO0kbceCmyML1pWjeWXpDFSHJWyFamLtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSueRPPp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5D6606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 11:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSueRPPp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDCE91F000DA
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 11:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025388;
	bh=c4nLvIZBy78UbY54nf8PhLD4/3BtbbfCKNa6+ogX9VE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GSueRPPpOlB5WAKxHUrvXVxFbTqpmhnVshZ+BnGrbJmPzzXcUB6PPMsDQFoOouMw9
	 puvXdhnfQ53U0DMBunvAXjarMu36ftlEwqsLCB8Q8eSExbeJYaK1flbavo7egJD0GW
	 F5d22I7wfRe9+3xM8qMyQVMWpeRIA8mIrjVutiRjqcSQV8RKKxFKFNiO7vUFYQafU/
	 uvsVXc7Q5+vjOIbVN4xiMg0W9ef2JEzYXcMhFFZbshLtJgKZVLzWitCeYqsmO1/Pz4
	 M/v8eByroj/Mk9f/Et8bIYmtuWyoBcDmjobZL4vtoLirDB2sQmMTTMg3B4BiXedKVx
	 j3LLNGXDkRTiQ==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c526cd606f0so249569466b.3
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 03:29:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH7l7PEed6EpgovADsHcwgqx2pfA9ZwD/HDRtrK8Q3U1QldJYGyeyGLL0nDwoGNFW/lMyqL@lists.linux.dev
X-Gm-Message-State: AB4q+uGT5CKJbfdhfzuMRegsA3qE9gW0sKbgXn/0Tl/t2euDCmO7Y0BZ
	Y2QOOj57zoldvhXIm6sn4A8cmbtxWXEskk/wKKZHzNhucHtuRAVDV7mFqftOFYe6VDxv6nkgjlg
	rYO8u1tteq5pgnVbGcImNzVg9dKEVVVY=
X-Received: by 2002:a17:907:9d1a:b0:c31:c767:adfb with SMTP id
 a640c23a62f3a-c59ea4a028fmr372563366b.0.1798025387535; Wed, 23 Dec 2026
 03:29:47 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222112508.3098685-1-holyting07@gmail.com>
In-Reply-To: <20261222112508.3098685-1-holyting07@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 20:29:32 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_72yE2gDyVZtvyGtZNw2qJsyaatsUv2_NWeaNVQcF6mw@mail.gmail.com>
X-Gm-Features: Aa3M54rJYejqVjs7RZ-89f6N9WJpdCCzygZSd2GZVkAl9MPg-AotN8xJPxcDN24
Message-ID: <CAKYAXd_72yE2gDyVZtvyGtZNw2qJsyaatsUv2_NWeaNVQcF6mw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: make the attribute resident under the runlist lock
 in collapse range
To: Kyungjae Lee <holyting07@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, liubaolin@kylinos.cn, 
	ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 8:25=E2=80=AFPM Kyungjae Lee <holyting07@gmail.com>=
 wrote:
>
> When a collapse range removes all clusters of a non-resident attribute,
> ntfs_non_resident_attr_collapse_range() drops ni->runlist.lock and then
> calls ntfs_attr_make_resident(). ntfs_attr_make_resident() walks the
> runlist in ntfs_cluster_free(), which expects it to be locked for
> writing, and then frees ni->runlist.rl and clears it.
>
> FIEMAP does not take the inode lock. ntfs_read_iomap_begin_non_resident()
> takes only the runlist lock, and maps and merges runlist fragments under
> it. FIEMAP on the same file while collapse range makes the attribute
> resident therefore uses the runlist array after it was freed, frees it a
> second time when it merges a fragment, or dereferences ni->runlist.rl
> after it was cleared. It can also map the collapsed clusters back in
> while the attribute record still holds the old mapping pairs.
>
> Keep the runlist lock held from the runlist update until
> ntfs_attr_make_resident() has returned.
>
> The problem was found with an AI assistant, and the fix and this
> changelog were written with the same assistant. Tested under QEMU on
> x86_64: with the change, FIEMAP running against repeated whole-file
> collapse ranges gives no KASAN or lockdep report.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
Applied it to #ntfs-next.
Thanks!
