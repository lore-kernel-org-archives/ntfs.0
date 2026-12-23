Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021421;
	b=rKZworEBRiRMjlIoWtkMG/+2hpTcCZEmRTGIclcPOhJW9CSTK1nF4y3EmjaLueQXYk49
	 aTv8wXF+Ql/TpaVdWxCstZHeNb4OxUx8S6kME1GK4aFyJEIUc7zzzetmHd0TGjKCQX9/1
	 X7d1VVSRedeRtNal63/XKNmQiQA79rA/cuxVKlXZheUuiF85Zgy2LIx3LKSAPM+MBvcN7
	 WMsKaU4NE57syYFHaNJ/aZz9HP6BINYq8gbZH6lAtsg2ZkthxHFT11+RmTtLvcF+pLi5h
	 dSPo3vwnZRtlpr90KFdKPhHWBqNy+c9T9orc0nIyBR44vzBPVH27jq2Dvi0xXhNj55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xkHDx0E347jAUNPPqW3zeXeY4zy8/ZvtDVWj1wyUvHw=;
	b=jcjEOS8Dv8dSwPJGZKy7OwGdqrkTsySS8HsgPLZhZZW3O0Gj8jpJGH11b7gmFMqu4zTc
	 Eiy/B+qVGXIzX148O9ZzEhkp9ag/U3T7tJKga3k4QrIs0YBxCBy8j9Goyn5CoPtF0JcTo
	 iuAgzuhQShuH5QHHq3wCLIu5C8iVkLTR93Pwyt6StfwyYCLe4BzhUT/PNA+uNOrCh54mL
	 4sevDXiWNKelJgpsN0uvtT8M9wa1P80x43WWv+PnHAblwZZu/cXUcAzEbHpItjdBJyfT9
	 GYkKWsXqk/PKtmOJFTsU5eL1qTeWMFtx8QS8Xp9fkQxC/zqcw5oZR0EpkQdvo1v/Jpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwzlILgd;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753CB606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 10:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 753CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwzlILgd
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-924912b2c25so15900506d6.2
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 02:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021420; x=1798626220; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkHDx0E347jAUNPPqW3zeXeY4zy8/ZvtDVWj1wyUvHw=;
        b=VwzlILgdhecjALRmVQdp8E3Xs6fZHLefBMkAuIsMkRJXemgiXO4QDWgKlaGYRSANze
         nLqpUQPgZ+W8C7POI97tYAg1F7hTwCkjqbOmtHe10mhqrtaRfsvyY9+h1uWRtxJrRCN6
         ihweXOTcN87LhVOLLTKNt954hMazj2sKCLRjtPzd0Ookr8QtWTtVdHj+ypKGPN0La8Op
         6SICIoydT0X6kklCKFt9kvwdwC5AoUdPLLSTZfBuB20i3vTYcT8pNTnSSlAm1XqxQFbW
         YEPfPPwHeBvQmT/UorqQ6lItpwnflMCAqwwHP/rgf3kVQCwap3lAI5J1JNctUs6iI4Bm
         PW0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021420; x=1798626220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xkHDx0E347jAUNPPqW3zeXeY4zy8/ZvtDVWj1wyUvHw=;
        b=b5b9B57cNTTGCBtTPjF55ysP//O3aqUd0MYTTx7o+tusuoSWv06irDSTLAv1nftXyP
         6BQtajdt1FTRFpW3zVEL6QRMZlAF+oVfpT9VbeWeCcs72PQa+1/hosAm0vsrM7cvxAgm
         KXpesGmUGjEOJSJMWWPHHLs1Mlj6HXWGnIAFQ1hCtJHh26o891rHXjczlNlEVwCCjS3Q
         H00cWj3RNeewleo9hjGx9iEiCa2IVtBudqiTvy422VMUk2mhr38MKKQIWCEqs1pLQX/p
         YarOJrBYib2JC9PSi41Ofr6xo8erl7TkACwyHRlyUjoS03yFr9ranqsOhFZPNTn0LNTd
         fFpQ==
X-Forwarded-Encrypted: i=1; AL+hErE95ho3gZg+yN4x7uAitoSZi1GwTY8apWtrfAu4IGGsYRqc/Jg1BLM9kzjUHC5dKm4X6J0W@lists.linux.dev
X-Gm-Message-State: AB4q+uEPhs8s6eANHi8IRIXzxbcM1+PW3wk6pY7lQIWP6vR1QR1PpRP0
	8uuJ9mS2YCayNp54XtDDMo2vDRR9n4MTWzg/LLOvdwbc1MAuNJq+IB4F
X-Gm-Gg: AZFdTZdr8jVigA5kmZ4iAn5GxhWy+D1Kl4lAK2sArYjZvVS0CFGfpQA6sL2KLx/FUPf
	jix9gpVQIQZKT7K3HVOuVNgDjyN6EUNkk+r3t+HsGa4/TMndoC8Uk9hD1IIMV+ku1fccaYMJi+n
	sNhnvlQG8FD8F6PS634xCvorz36tywb7fsWS59mwEC1BAfVkzy2wdgRnUExbIBChZVc56nNM5+a
	Cde2xJ6fNFH+PyuMr0yiuUAmas9XlpQxUTRhJ7XOvnV5eO1/1B+sIb1+qnQGp0jk36j8FW7twxh
	18d32C7P5Ik3HE96kZI7YvVVpPBS+FiO4tA0ycnWTzPYIuatS88WTdtOvO8EGkmcWfm0EPTsrw6
	ZZjL37nOiHZkmw87EdUTtyUM1rHVqnYVeI3fD36ThETjhwLgP5rm+0xpEsEtA00Zrh4to46i/qD
	pYP9vfq+B7o2I8lbYOZ8EVQX12eyweH8vdPgqLOmXXwqYNMmo6L0I1APW0TB3bvwZ4KKHJedVUX
	RL1e1Nb9+hJvrftFVpnWTbyDdkBkZijGfC96H+trlvfJsZoVFQokX+nNC/q1GnNfrZj5TufFpF1
	mZldX4Lje1/oTHOPtwXiSHP+vuuZHo2HW3Ld+NpFcX73qh3ihTC1ERcuBpVIK7UZ/5SXw54qJ/z
	AcfnQbOflI/mhj1FsZMAI2dA36w58o1qPIrdIxt8dOz3hP0CLYNf8RJ8fpZrPteppcF7RFxwatQ
	==
X-Received: by 2002:a05:6214:5707:b0:924:9d15:9cc4 with SMTP id 6a1803df08f44-9249fc688c7mr96099716d6.13.1798021420363;
        Wed, 23 Dec 2026 02:23:40 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm96746916d6.39.2026.12.23.02.23.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:23:40 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: accept old mapping pairs in an attribute that ntfs3 emptied
Date: Wed, 23 Dec 2026 05:23:37 -0500
Message-ID: <20261223102337.3830943-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-285738@kernel.org>
References: <sashiko-outbox-285738@kernel.org>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Does the Fixes tag point to the right commit?

Yes, it does. The failing check in ntfs_mapping_pairs_decompress() is
older than both commits. Before 495e90fa3348, the extend path in attrib.c
did not decode the mapping pairs of an attribute without clusters:

	if (!rl && !allocated_size)
		goto first_alloc;

495e90fa3348 removed this shortcut, so writing to such a file has failed
since then. 11ccc9107dc4 did not change the check. This is from reading
the code, I did not build the old commits.
