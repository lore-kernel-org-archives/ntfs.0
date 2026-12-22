Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944442;
	b=D9H92V8MGhjaootBFGQPFUrKgFwzuPntmLHXp0n8xLIDdy37RxKdJs3w0poAqL+29L7D
	 lADdGZkEl8kNhILOUMKY5dXObKZIBs6UWk2SPs0q1BAIzNXkQZTReyPaL3WWL3d+QC63E
	 MzEN3udhVUy30L0lErVjBsnsrTa8zK/iEEMRTe7FeLbhTebHgk5QpGoVqUiiWkJL3CQ9E
	 lqlFlFX859alb7bo/kOE7IlmfrJ0nDS9ljjeb4PTjKyHruMcEsCZXYToY2+VOFV25z3hd
	 Wk7GEqmWHMo6Wn1RNc5CV6vUDlr2QwTKbKKXfT+6j7yq5pu8K1IH5+PDPTsPrgpsTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944442;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YtqrF2/1Y0HMHCsHPVOJxRft8f0N7QEdXvLhO+VM8N4=;
	b=qQsPkUC4agdMR0xxs0ZN8PFbyfhhKdC6ELfzOo7cdl0Gk7oyxXdiT7P983UEDpNsKYf5
	 qxDWWyjfySjHGgXv0kdBy4puZKgJktV5FkYfxDJ7h7B+5DMjIoC9WUTSRrhrNcTv2u1Rj
	 YuVKSZ26T/789/i286b3ui2ATxf1PlSQab5Z/5QYHLREydcPoTPgxHzsRk5xONxG0DYLN
	 EFSkS8TBN7pGBIHmRYmQY+YEi5O+R8i04e0F6TMveA9VFXVJT9zx762fGY7hcU/P8IdMC
	 8DE8yqQuQKA9CcQkJ4RT7brBREpCpoUV1Pd1S8Kqklj1IQUic0CPAeQBhIG73TSCbeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UOrJqXWG;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513C1606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UOrJqXWG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797944429; x=1798203629;
	bh=YtqrF2/1Y0HMHCsHPVOJxRft8f0N7QEdXvLhO+VM8N4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=UOrJqXWGzDolsd2Au0KGbfZ1pJa9oD3Zoi8NbvQlluRCbmRebGUmHUukLoPPcnLKI
	 bzFVmV07zqiUFP/qX+f0OlzP/K7eQz4caZjOB0l9DRehsW7XsApO3/yKOqJfZ95hnE
	 NJEql0coJXAkTStjohW/TOsrPlWyBlR16Wn8sJkLNB3iH0DCk8Yb5LKl5h5rZzjqVf
	 fTxQCO3AilvzmcKJnSg97HFzoqKn4Qy5SxGejpqs2V37QMWO0lyMk5Cydqwb0kLCxy
	 eWowj8WYN+Hit6fUdRQRkCwFRTAWHqhLVv5qwAk94epA/R6F/BtqiwZJu4hyx5K51e
	 Pw3TH+yBh+I9A==
Date: Tue, 22 Dec 2026 13:00:23 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
Subject: Re: [PATCH v5 5/5] ntfs: do not hold mrec_lock while readdir copies names to user space
Message-ID: <179794442132.1580877.15956100144261897782.b4-reply@b4>
In-Reply-To: <2b15cad8-86c5-4fd7-ae80-5ab5138690ec@163.com>
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me> <20261221-ntfs-metadata-folio-nofs-v5-5-208eacbbb9fa@proton.me> <2b15cad8-86c5-4fd7-ae80-5ab5138690ec@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 907a58b623fce9d5820682897a13019ef9de4a0d
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 02:51:53PM +0800, liubaolin wrote:
> The "not sorted" check in ntfs_readdir_fill() stops the repetition
> only when it is the kernel buffer that gets full.  When it is the user
> buffer,the key is saved here instead, with no check, and the repetition
> comes back across calls.

You are right, thank you for testing this. I reproduced it on v5 with
a directory whose entries are b, c, a: it returns "b c" on every call.

v6 [1] continues after the last name it returned, instead of from
the one that did not fit, and every name after that must sort behind it.
Your directory now gives "b c" and then -EIO. Patch 4 has a check
of its own, so that patches 1 to 4 alone do not repeat names forever
either.

All five unsorted orders of three names are now part
of tests/ntfs_readdir_user_buffer.sh in linux-ntfs. I kept your
Reviewed-by on patches 1 to 3. Patch 4 changed, so I left your tags out
there.

[1] https://lore.kernel.org/all/20261222-ntfs-metadata-folio-nofs-v6-0-47e4=
585bdaf1@proton.me/

Thanks,
Ernest

