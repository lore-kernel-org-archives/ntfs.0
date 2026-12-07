Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610589;
	b=lrM+t0zt+k/Q3MDPa9rv7Gk5glejhXqq1Cic1o/4FAUdojpwuzsHmSCaSauAFypyE1mY
	 Uxd9mLzUvyp796Lol2eLkdsCxwMMBPseoXjQnbSTD9IfW/y4aX9LR9ka506EJZVqJkMOi
	 FEE2JHFyoODDBVVKiOjB06gLHvQ3J8QnKJyYZjxK4Bnc2xXNuYut5Z+wUnM4nHJ5jJywR
	 ZLKmqspi7yiBibQjqng5w3N85/NL0ScX05SF98GGO57ANT697mhVwZHnPVaTQ6oGjyrPd
	 pyDCyI5Arzu/F8I9rA2kp9rVhQDxKq3lagdxEFBsqny5URnMwQGCg4kl2SYapTirUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610589;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Hx/hvit5HLPePeyfun34BvaoLRcY+Dhz0+qnYgKNbEw=;
	b=gpbOuMynp/6CyZxhFqaxaJExKLosGtXwdDFXSbJjy0i38J2k5b2CUJSEs6LNm6Ny7lrL
	 36aIUjstg0JXdPfcWHWvpEevPv5anJqN/yVeIQuckEHNNvF0EPMrMeqijC+tYuVp+XoWz
	 nUt7xnaNTX4mwv1EhZSfk//wYHv0J0Di5M2vt2dw+jyHpkedWGxxNm+VgYcHH6tsuIeQZ
	 7zeclIpYQusCtYBKmUZFdmlUPMSzRgoOWP8dDqDtrzxqnS50LsnT1QVKmTOXn/JE09mR5
	 cjN9qYZYxgg+p/IrB9q30b6GtdXX5ujT/KyBidpIoHJoTNDlHdf9ebZ54AoSwkzIjLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Cws51nIC;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE65606A31F
	for <ntfs@lists.linux.dev>; Mon,  7 Dec 2026 02:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Cws51nIC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=Hx/hvit5HLPePeyfun34BvaoLRcY+Dhz0+qnYgKNbEw=;
	b=Cws51nIChf2mEsMbzJKOV7TY8tEBCWLLfrF1VBLzvn4JFf+JbdELPLCHo0U0Yc
	ExO4gK2z+dxHN8biN4fHYsPWEt5NeEjNt3Oynd98YVwyPvRomAnB9R9TuN+WZKnP
	FL3TEnITyBfIHdF3R7E1/bgPNttizOdWpP+85RyIoisiU=
Message-ID: <b71ee255-47a5-40b2-b14d-89caa9345a08@163.com>
Date: Mon, 7 Dec 2026 10:29:33 +0800
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/31] Report NTFS metadata errors and shutdown through
 FAN_FS_ERROR
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev,
 linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
 <CAKYAXd_CGFi-5bPk3kQnGinO8pqGy4pV=hJ6qJpiSaaqmPzzOQ@mail.gmail.com>
From: Xuewen Wang <wangxuewen_ky@163.com>
In-Reply-To: <CAKYAXd_CGFi-5bPk3kQnGinO8pqGy4pV=hJ6qJpiSaaqmPzzOQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3fyEMGhZr2ZqTMw--.14114S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1rCr45KFW3WryfWw4rXwb_yoW8GF1rpF
	ZYk390ka1kt3W8Jwn3Jas2va40vFWSgFn8XF15Gw12qrs8GF1qqFWIvayUu3WkuryrKw12
	q3WUK3s3Xr15ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUFjg7UUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC7w7p0msWGg4M9gAA3J



在 2026/12/5 15:26, Namjae Jeon 写道:
> On Fri, Dec 4, 2026 at 4:49 PM Xuewen Wang <wangxuewen_ky@163.com> wrote:
>>
>> From: Xuewen Wang <wangxuewen@kylinos.cn>
>>
>> Report NTFS metadata corruption, failed recovery and shutdown through
>> FAN_FS_ERROR. File events identify the affected base file; volume events
>> cover errors without a safe file reference. Preserve the volume error bit
>> and errors= policy. Before SB_ACTIVE, metadata reporting helpers record
>> the volume error state without queuing an event.
>>
>> Use -EFSCORRUPTED (-EUCLEAN) for confirmed corruption in the updated error
>> paths, both in reports and in failing NTFS operations. Preserve genuine
>> I/O, allocation and unsupported-format errors. Ordinary EOF and missing
>> names or streams are not corruption. Partial-I/O and best-effort
>> operations retain their return semantics; independent recovery failures
>> can report a different errno from the initiating operation.
>>
>> Based on ntfs-next commit 660cb7022966 ("ntfs: map a read past the end
>> of the runlist as a hole").
> Please check Sashiko's review comments:
> https://sashiko.dev/#/patchset/20261204074924.3927421-1-wangxuewen_ky%40163.com
> 
> Thanks.

Hi Namjae,

Thank you for your review.
I will go through the Sashiko comments carefully and fix the issues in 
the next version.

Regards,
Xuewen


