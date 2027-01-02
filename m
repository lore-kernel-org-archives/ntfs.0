Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890480;
	b=ovXutvC7as3eg6x1W2fhgaW5ExsFpijWvCg5mnNywRilldSzA0Wch6H6HpfHYPHKRLuZ
	 lOkroNbs7OLn3sHlba+H2FaQ8USpqNnuymfDAdmmS8pWBbdo7Lt7s0OptxjKIh1C9R9uV
	 csp+8QT9vAvq7gs72PkyuJDVacEE173fHlt57e+5E1ZS7ZNjj8XEr+LvS0l0wyYrOe2eX
	 6Z+hVX1YDleFqWyETavcDADusagXbuK67RKr65j881l9QyPP4HcvJz5RHcc7Oldc4HB31
	 yLt2UHgiipTctvNp0Csqpvc10yBK7/SDueO3hADWgabPloaFDHIadhLu8uxetXRO3gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/nMb0XBg8JAdAJYROZMyXiJ9PdcbC3zsQdBPtC2Xsd4=;
	b=jvPR8XocF6nM9k/1s+5v+Owq1wyqJL7YqXayRBaasy7kxRornaKkDBnRV4YoNJqDuoNr
	 2rltwso/E4Rzf4YJ4zWhSgcKbXIT1TE2EIshVRSy0nWWNY33yWlysJTXuXTW/do8Fdwv+
	 T168YDaczn8SCyMRW5bHniedHCwGkVdhlCn5cayuN7rob6WGdOP1Y4iWM2PUubEBj9aNo
	 sMKCQa2fo0Jw7dEdxLv+lsPNV61CVjuUaxcA5MSx66T3+TkmtRv1Di8eq1E5eJi54NXEF
	 CS+8gyYtQdFnNd/MquN0QZoLHlbnBrKCGfFkn5mduJYxx79Y2DGmA9M5Ts3NvGiolAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWX1Se79;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44293606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWX1Se79
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77D8A1F000C4;
	Sat,  2 Jan 2027 11:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890479;
	bh=/nMb0XBg8JAdAJYROZMyXiJ9PdcbC3zsQdBPtC2Xsd4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VWX1Se79OsCXjt/JrwjhgaURBmpl+3ZlUZFM7LlJItyzC3V5Px7Q52mMlrI3UKdpD
	 sCXQSJYyM9q0QYa9Bv5roAL26tmlsHNA/N7wD/z17Ssoa3BeCjBjPj+tDJz+a0dV2G
	 VF9hoARpx9OVFSTxVL/8ozLFjSKtEgzZjbeufNHyEvc+dwF9IhoeVeVvV0JSPBwVL0
	 SDZy1Kn3uS7kgzR5dRHwP38UjXRctX+fJZ/Y9rb2IJyr4N9l5N3DDZ2Jt+K9htazNV
	 mMzh1iiwgI2MIA7LDheHtDUozKulOb3glLM305z8wuqCXP3CGpcZQO4ulBvzwcAQUQ
	 RSHcYmZQcjEgQ==
Message-ID: <sashiko-outbox-295369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ntfs: enable cgroup-aware writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <cover.1798888824.git.liubaolin@kylinos.cn>
References: <20261224151809.665945-1-baolin.liu@linux.dev>
 <cover.1798888824.git.liubaolin@kylinos.cn>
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
Date: Sat, 02 Jan 2027 11:47:59 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ntfs: enable cgroup-aware writeback"): 4 potential issues (1
  High, 1 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798888824.gi=
t.liubaolin@kylinos.cn
