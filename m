Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111210;
	b=Rdtut6n51Jjam+1v+8l4lOKB1eP79qtpqEbkd2c7oizU0/aT4+OgyyxCx9uJWU6PQ3qd
	 nm8ZtfxpWUakK8Jj+O85sGlH8rq8b5CpR+1d1UPuQlV+1FsaN/kFoeEpcvmWZK7aspjBv
	 O+In4NWNffu5TLhgR6n6lAoJPc/v5AxURCCW1fYCj3dnbKHDUqrfbqhdnP4kS/Ajwvxl1
	 uh48sGY2pNa5a/pMc0zlluM15dzz/fJTHsQUhzADTQ7Z1pGiGGByE4sI6ZJZ6yrTrR++h
	 WdrlM8iwxAQ0bZidFEACGA5vkIWIJJxgU04IqGZZYutCGEKYZZRFc3/OEWcyzfWJ/og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111210;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=w1AqEvcS+EVaARNdmou27EAXY64HqnfrOQyDum0gPbo=;
	b=E+lFBf7FgeL++VXvfBzbjobq4DrYouvvM25B4FTMrYZXWCwYfBlacYB0LyE0rzI98O18
	 0Nl/z2bB1+MXTm27rT7hqCrZeOrRTUfHt/utIJhN+Z2aWK5MRaa3S7kPNvg1T+spJT2F7
	 8/SW5SJf6XAWEGmMjMrGgYgcyADcsVEt3uZ7xEfrPE8VHbbVfgh8ce37ohUmbfPTErQUJ
	 R+Tk7V8Af1gL/+DwvRp8Z52o+uReOn4keYNAtLloXXD8N9Rc6dLQlLqKk90Pcgur4s7Ui
	 kqjCT/SpXuspfkN/NSTFCutf/dQZv8C8iD8jQVp8hy/NnJLgEalty/34xz3dyMcrATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Uzcbk4vp;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968F2606A31A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 07:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Uzcbk4vp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=w1AqEvcS+EVaARNdmou27EAXY64HqnfrOQyDum0gPbo=; b=U
	zcbk4vp5MtHHGerpqq86zEbNszYJrqa7cHkgMhUl3hoxOI7ccmcZSsdSwibLr90u
	cvN7tBKC23FgIgtR37iLzc4p2XuZxfdCeUjnsP0ePXmSA0bVGAMDKYQGDsgIahTq
	hRzcjoHjIgC4U21ousc2nuR1urSDnNCaf8D6nnyN/Q=
Date: Tue, 1 Dec 2026 15:46:34 +0800 (CST)
From: dd  <zhongling0719@126.com>
To: "Hyunchul Lee" <hyc.lee@gmail.com>
Cc: "Hongling Zeng" <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
	liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re:Re: Re: [PATCH 1/6] ntfs: mark the record dirtied by a resident
 write at iomap begin
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 126com
In-Reply-To: <aw5K0_-WbAcR09dq@hyunchul-PC02>
References: <20261125073547.154150-1-zenghongling@kylinos.cn>
 <20261125073547.154150-2-zenghongling@kylinos.cn>
 <awfxklnX3OVrMoom@hyunchul-PC02>
 <3badf580.6efb.1a217323192.Coremail.zhongling0719@126.com>
 <aw5K0_-WbAcR09dq@hyunchul-PC02>
X-NTES-SC: AL_Qu2SBP2avkki4imaZukfmUoQhu82WMW3uvog3I9UP514jAzjxg8FfFxFImDV0+uELwmPsCWVdSdk9vVkXY9hbb0NiphNA0IDlExoPs4Wm0AMlw==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-ID: <70c84537.5c60.1a23091db30.Coremail.zhongling0719@126.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:cykvCgD3H3Zaew5r9jBrAA--.36759W
X-CM-SenderInfo: x2kr0wpolqwiqxrzqiyswou0bp/xtbBoRpTJGsOe1qlOQAA3U
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CgoKCkF0IDIwMjYtMTItMDEgMTI6MTk6MzEsICJIeXVuY2h1bCBMZWUiIDxoeWMubGVlQGdtYWls
LmNvbT4gd3JvdGU6Cj5PbiBUaHUsIE5vdiAyNiwgMjAyNiBhdCAwNTozMTozNVBNICswODAwLCBk
ZCB3cm90ZToKPj4gCj4+IAo+PiAKPj4gCj4+IEF0IDIwMjYtMTEtMjYgMTY6NDU6MDYsICJIeXVu
Y2h1bCBMZWUiIDxoeWMubGVlQGdtYWlsLmNvbT4gd3JvdGU6Cj4+ID5IaSBIb25nbGluZywKPj4g
Pgo+PiA+PiAgCj4+ID4+ICsJLyoKPj4gPj4gKwkgKiBUaGUgcmVjb3JkIGhvbGRpbmcgYSByZXNp
ZGVudCBhdHRyaWJ1dGUgY2FuIGJlIGFuIGV4dGVudCByZWNvcmQuCj4+ID4+ICsJICogTWFyayB0
aGUgcmVjb3JkIHRoZSBsb29rdXAgZm91bmQgZGlydHkgaGVyZSwgd2hpbGUgdGhlIHNlYXJjaAo+
PiA+PiArCSAqIGNvbnRleHQgc3RpbGwgcG9pbnRzIGF0IGl0LiAgVGhlIHdyaXRlb3V0IG9mIHRo
ZSByZWNvcmQgY2Fubm90Cj4+ID4+ICsJICogb3ZlcnRha2UgdGhlIGlubGluZSBjb3B5OiBpdCBp
cyBzZXJpYWxpemVkIGJ5IHRoZSBtcmVjX2xvY2sgaGVsZAo+PiA+PiArCSAqIHVudGlsIGlvbWFw
X2VuZC4KPj4gPj4gKwkgKi8KPj4gPj4gKwltYXJrX21mdF9yZWNvcmRfZGlydHkoY3R4LT5udGZz
X2lubyk7Cj4+ID4+ICsKPj4gPgo+PiA+SWYgdGhlIHdyaXRlIGZhaWxzIGJlZm9yZSB0aGUgZGF0
YSBpcyBjb3BpZWQgaW50byB0aGUgcmVzaWRlbnQKPj4gPmF0dHJpYnV0ZSwgdGhlIE1GVCByZWNv
cmQgaXMgc3RpbGwgbWFya2VkIGRpcnR5IGFuZCBtYXkgYmUgd3JpdHRlbiBiYWNrCj4+ID5ldmVu
IGlmIGl0cyBjb250ZW50cyBoYXZlIG5vdCBjaGFuZ2VkLgo+PiA+Cj4+IAo+PiBUaGF0IGNhbiBo
YXBwZW4sIGJ1dCBpdCBpcyBoYXJtbGVzcy4gIFRoZSBtYXJrIG9ubHkgc2V0cyBJX0RJUlRZX0RB
VEFTWU5DCj4+IG9uIHRoZSBiYXNlIHZmcyBpbm9kZSAoX19tYXJrX21mdF9yZWNvcmRfZGlydHko
KSksIGFuZCB0aGUgcmVjb3JkIGlzCj4+IHdyaXR0ZW4gb3V0IGJ5IF9fbnRmc193cml0ZV9pbm9k
ZSgpLCB3aGljaCB0YWtlcyB0aGUgYmFzZSBtcmVjX2xvY2sKPj4gYmVmb3JlIHRvdWNoaW5nIGFu
eSByZWNvcmQuICBUaGUgd3JpdGUgcGF0aCBob2xkcyB0aGF0IGxvY2sgdW50aWwKPj4gaW9tYXBf
ZW5kLCBzbyB0aGUgd3JpdGViYWNrIGNhbm5vdCBzZWUgdGhlIHJlY29yZCBtaWQtY29weTogaW4g
dGhlCj4+IGZhaWxlZC13cml0ZSBjYXNlIGl0IHdyaXRlcyBvbmUgcmVjb3JkIHdpdGggdW5jaGFu
Z2VkIGNvbnRlbnRzLCBpbiBhCj4+IHdyaXRlIHRoYXQgaXMgYWxyZWFkeSBmYWlsaW5nLiAgVGhl
IGJhc2UgcmVjb3JkIGFscmVhZHkgZ2V0cyB0aGUgc2FtZQo+PiB0cmVhdG1lbnQ6IG50ZnNfd3Jp
dGVfaW9tYXBfZW5kX3Jlc2lkZW50KCkgbWFya3MgaXQgZGlydHkgcmVnYXJkbGVzcyBvZgo+PiBo
b3cgbXVjaCB3YXMgY29waWVkLgo+PiAKPj4gRGVmZXJyaW5nIHRoZSBtYXJrIHRvIGlvbWFwX2Vu
ZCB3b3VsZCBoYXZlIHRvIGNhcnJ5IHRoZSBpbm9kZSBvZiB0aGUKPj4gcmVjb3JkIHRoZXJlOiBi
ZWdpbiByZWxlYXNlcyB0aGUgc2VhcmNoIGNvbnRleHQgYmVmb3JlIHJldHVybmluZywgYW5kCj4+
IGlvbWFwX2VuZCBvbmx5IHNlZXMgdGhlIGJhc2UgaW5vZGUuCj4+IAo+PiBUaGFua3MgZm9yIHRo
ZSByZXZpZXcuCj4KPldoYXQgSSBhbSBjb25jZXJuZWQgYWJvdXQgaXMgdGhlIHdyaXRlYmFjayBv
ZiBhbiB1bmNoYW5nZWQgZXh0ZW50IHJlY29yZAo+b24gdGhlIGZhaWx1cmUgcGF0aC4gbWFya19t
ZnRfcmVjb3JkX2RpcnR5KCkgc2V0cyBOSV9EaXJ0eSBiZWZvcmUgYW55Cj5kYXRhIGhhcyBiZWVu
IGNvcGllZC4KCj4KWW91IGFyZSByaWdodCwgYW5kIG15IHByZXZpb3VzIHJlcGx5IGFuc3dlcmVk
IGEgZGlmZmVyZW50IHF1ZXN0aW9uOgp0aGUgc3B1cmlvdXMgd3JpdGViYWNrIG9mIGFuIHVuY2hh
bmdlZCByZWNvcmQgaXMgd29ydGggYXZvaWRpbmcgYnkKaXRzZWxmLCByYWNlIG9yIG5vIHJhY2Uu
CgoKPkkgYWxzbyB0aGluayBjYXJyeWluZyB0aGUgZXh0ZW50IHJlY29yZCBpbm9kZSBpcyBub3Qg
ZGlmZmljdWx0Lj5pb21hcF9iZWdpbigpIGNhbiBzdG9yZSBpdCBpbiBpb21hcC0+cHJpdmF0ZS4K
Cj4KQWdyZWVkLiB2NSBkb2VzIHRoYXQ6IGlvbWFwX2VuZCgpIG1hcmtzIHRoZSBleHRlbnQgcmVj
b3JkIGRpcnR5IG9ubHkKYWZ0ZXIgYnl0ZXMgYXJlIGNvcGllZCBpbnRvIGl0LiBUaGUgYmFzZSBy
ZWNvcmQgaXMgc3RpbGwgbWFya2VkCnVuY29uZGl0aW9uYWxseSwgc2luY2UgdGhlIHdyaXRlJ3Mg
dGltZXN0YW1wIHVwZGF0ZSBtb2RpZmllcyBpdC4KCgpUaGFua3MuPj4gCj4+IC0tCj4+IEhvbmds
aW5nCj4+ID4+ICAJYSA9IGN0eC0+YXR0cjsKPj4gPj4gIAkvKiBUaGUgdG90YWwgbGVuZ3RoIG9m
IHRoZSBhdHRyaWJ1dGUgdmFsdWUuICovCj4+ID4+ICAJYXR0cl9sZW4gPSBsZTMyX3RvX2NwdShh
LT5kYXRhLnJlc2lkZW50LnZhbHVlX2xlbmd0aCk7Cj4+ID4+IC0tIAo+PiA+PiAyLjI1LjEKPj4g
Pj4gCj4+ID4KPj4gPi0tIAo+PiA+VGhhbmtzLAo+PiA+SHl1bmNodWwKPgo+LS0gCj5UaGFua3Ms
Cj5IeXVuY2h1bAo=
