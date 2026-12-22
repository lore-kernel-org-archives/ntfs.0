Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939499;
	b=k5iOnc8IqHWWbi0EvaLGnNgnQluj46AGhSHM2sx1+01RnuspPQbnkK4egozdteJ8QJBe
	 iDKzTMubQzuEcrKcjto+DTfWOHqaDh81yQqkRByjtNEOCfIaeDI30sejrtJt8gKr2xC7t
	 Wa8VlgUmf+wCKUbdxggoYRwrpE62ChUDQOYPzt5YjXWbJzlHJcUsiia+LCw1UXYAQ2/Nc
	 +ocNVCz9iwMwvQ0kC/rz4dopzw9UUdFVKttLT8mjo5x+YLpzSFP2IgsCy/2bzQOprje8v
	 OaP5gbf+LpodBd8tSEDPfaSPwLKY8YbEN1Hm5iNdMtgj5LgUpaZH3AlclifeQMlXuRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gO6l7RAg+hLi309CfIHTnjRieufhUjTsec1NHNp+0dE=;
	b=MUnLtrDw5e+Omk/iE8Y5dkbJHGGKlzAuOOJzgHsskzuLyEniDPuFju5aiExIlUnMwNHg
	 4eusq1NkWwbhqQhxtOtbAFzashUW+DIMtjdNPzzNsqY6P4bnspHLnWsxcD+/OT11sclvt
	 3YC0B6Pl31JDOnAerMRngxK7WL6IkyugIDiGS2cUx3fpRi6MpLuOzLD4D/wOEml6BpwP/
	 ozNGai7qw6Tr9xY/BmNwAr5kak2Epp3aeL6QqLOkekivEcxBbk7QDLvnyqk2eNMu570pN
	 s4ddi6rwkEk9LLM8fiV0a/YtpFffQ+8Lmtpt6p0ZwzeIHt8pVpH42+dJC8h+Wllg5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN1uyZHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FC2606A695
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 11:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN1uyZHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB8A1F000D9;
	Tue, 22 Dec 2026 11:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939499;
	bh=gO6l7RAg+hLi309CfIHTnjRieufhUjTsec1NHNp+0dE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PN1uyZHPjqzJ/kzfDTPdflsj83kGcJ0TSKGjImLm6dbB1MtIUAKNOdRqQ/AUUjxxl
	 1Bzstz5nI5DPPseiCaJLknE7fL69jjyxLQ5BrTX1jWp0TVvF5ivQXnQpCdD3mtWXtG
	 gsDJqiOOeOSEyThU40KYGENbu3q7DdEJTFrGMQFPcvuDXcIJjZIyPQoGLa9eS4G5SX
	 YlIeKd78tRFylSwhsSLRCSA/xeCOspKd+VmWa5BuTpjuv9dctZOhIHU9fuy2FiaQuH
	 1gPmMA3fVwyJ6OBHOY6l+sep+Ngijxbb8rbJeVKl4MTnzRsw09FrUjQ5ef/dO9JCTg
	 D5io4TcYiz5eA==
Message-ID: <sashiko-outbox-284210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: make the attribute resident under the runlist
 lock in collapse range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222112508.3098685-1-holyting07@gmail.com>
References: <20261222112508.3098685-1-holyting07@gmail.com>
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
Date: Tue, 22 Dec 2026 11:38:18 +0000

> When a collapse range removes all clusters of a non-resident attribute,
> ntfs_non_resident_attr_collapse_range() drops ni->runlist.lock and then
> calls ntfs_attr_make_resident(). ntfs_attr_make_resident() walks the
> runlist in ntfs_cluster_free(), which expects it to be locked for
> writing, and then frees ni->runlist.rl and clears it.
>=20
> FIEMAP does not take the inode lock. ntfs_read_iomap_begin_non_resident()
> takes only the runlist lock, and maps and merges runlist fragments under
> it. FIEMAP on the same file while collapse range makes the attribute
> resident therefore uses the runlist array after it was freed, frees it a
> second time when it merges a fragment, or dereferences ni->runlist.rl
> after it was cleared. It can also map the collapsed clusters back in
> while the attribute record still holds the old mapping pairs.
>=20
> Keep the runlist lock held from the runlist update until
> ntfs_attr_make_resident() has returned.
>=20
> The problem was found with an AI assistant, and the fix and this
> changelog were written with the same assistant. Tested under QEMU on
> x86_64: with the change, FIEMAP running against repeated whole-file
> collapse ranges gives no KASAN or lockdep report.
>=20
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222112508.3098=
685-1-holyting07@gmail.com?part=3D1
