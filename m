Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049523;
	b=stYx/cvFnDcavgiHqZ0qGRQR97DL46bVFfTNosbraQ/JNph4zQW3UPjpqtyRuJ9A3uQv
	 YVFwroPEWSns49ZGpjdtz696aLKHDTkOr++qWHJ2uVMw6D1hTa6GyBmkRUWxUtwNTJTDf
	 wMHoeqv+b8lAejwz1njkaMQOh+Be3NSSMtP277mj/Ex04qFqFpHpSwwv5TMaeElbu+yEi
	 C8O3czHdN2ci2eiRrOzQQHPKH9ODJDx9FxtGlN0ra2xQm+qQxqWRfzXh4CgOFl/kzeNqP
	 5uGzrOgwrDIbvtH7q+6FnIQv/Jrvsk/Ab8gSzPpXw3DfgRaAaB96RRuosNreL3fLE3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sKstXv9v3xQXtpreckEoTm9OWK1gcFUJkbuKL5glXYA=;
	b=wu+VlcWzCSYA0XR8JIhAPHAHFPWiqBJ3f6M6D3J8McgSU5vdgGqvANWk2LNmwGf/ptA6
	 8EtbcGHacPZ41f0+LtzgwizAxse/0P4XXpmlhEb0qT/y/XBFIfhOOTnbJ6fTQjG9snFnh
	 iWIbpConm3wxJQaDJTADHliIobKaUU2ctWxdLOMznO7RJetnqto+5vveoQw3DwRybhCwa
	 IYGfXwxdpVecMcgNJPbkaJAtc6VQkx56sK6u+MU2mP/6WzCqhFa9q+rofdPvoy/XH3rlq
	 caAPFy88IJS3qqcm3ZHxjulRuhLDl4n2s3pTxEiwNC3idsvvt5ksTkwlqXAJot4Z9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfFIdWUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F68606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 18:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfFIdWUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB5A1F000DA;
	Wed, 23 Dec 2026 18:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049523;
	bh=sKstXv9v3xQXtpreckEoTm9OWK1gcFUJkbuKL5glXYA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hfFIdWUDQjmwzA3uZqv4qAOx97RUVCXRVViGA3YHEbLEj2GRmkR0qR2lk0qtkKTNE
	 pu368y14D/TLzPaBmomsrlOFWw12pJb7J0EofStZsgYL8E5f8vbzZELdxKMzI/yIsf
	 eZL+ZDwmhwtU/HCuThB5xzTiqZ2B8/5oe87d3zMPNirZfUL8+ICF1KWwJFJNGCTyQv
	 wnDJks8R1g+rkZnRWy/3TOCL7JbBG4ypnWcXt/hdXZehZgVwe9T5VpJHe7EWtNB0Zp
	 Ah61hb8HzYGH8Y8J5oDd2Ut7OdRnGccYMN3vYj1/Ka4w8VYMBtq3LLi7Fnq+cP4yHc
	 44266GwD0TfGA==
Message-ID: <sashiko-outbox-286521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: validate index END entries and node VCNs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, ntfs@lists.linux.dev
In-Reply-To: <20261223175905.94064-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223175905.94064-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 18:12:02 +0000

> Malformed index entries can have the INDEX_ENTRY_END flag without
> INDEX_ENTRY_NODE, or lack a valid child VCN.  Index validation breaks
> out as soon as it sees an END entry, and the removal and reparent paths
> then read or write a VCN through such entries, which can read or
> overwrite adjacent index record bytes.
>=20
> Require END entries in internal index blocks to carry a child pointer,
> and validate the node flag and VCN before using an entry as a node in
> ntfs_ih_reparent_end() and ntfs_index_rm_node().
>=20
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
>=20
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223175905.9406=
4-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
