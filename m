Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF70606A68D
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 22:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rdoUrGKG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=GEadZxuM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:CC:To:Subject:
	From:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YA/Y7/QryBO+YeGgfozAOyMJEtUSFvOOrHEkc+UazCk=; b=rdoUrGKG9G1kq3HjpW8eIqD6hU
	DM5pjoSxDprd8/kcalJL/SdReN0IC4SIrrGwTxdBWmRJioMC4v6ruIqbM708lf2mdG59PhyoexId7
	25dZhtj2QIlczxSGX4KPcadQmjd6BwQSpiEoqNQX5AeNVXGV+vcAnPrcZU627U1tOFZ1GvLiRTMIh
	EvWa1sRqF5pGyr26I1+RPAHHGoNw0PLT8PPr09OGvvpKHJuN2RKrs/FGF5o1sN1O5lHQ2TuwrPdyM
	MO49NtgmY6JTisDvH/luMq/JxlmdcwXaLyx1U5EG66azsseuoyCuuzYmKeuJOi5VPZeaMyNZ+nCS9
	39/JnGJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflt9-00000009Ilc-0mYS;
	Mon, 21 Dec 2026 22:29:51 +0000
Received: from 13.511.mail-out.ovh.net ([178.33.255.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflt4-00000009Ijo-41jT
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 22:29:50 +0000
Received: from ex.mail.ovh.net (unknown [10.108.42.172])
	by mo511.mail-out.ovh.net (Postfix) with SMTP id 4jtXxf52c5z9rwg;
	Mon, 21 Dec 2026 22:29:42 +0000 (UTC)
Message-ID: <9530f37c-2351-437f-a486-83242c8014fd@aliel.fr>
Date: Mon, 21 Dec 2026 23:29:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali
 GPU
To: Neil Armstrong <neil.armstrong@linaro.org>, Lucas Tanure
	<tanure@linux.com>
CC: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lee Jones
	<lee@kernel.org>, Kevin Hilman <khilman@baylibre.com>, Vinod Koul
	<vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Manivannan Sadhasivam
	<mani@kernel.org>, Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu
	<jian.hu@amlogic.com>, Jianxin Pan <jianxin.pan@amlogic.com>,
	<linux-amlogic@lists.infradead.org>, <linux-clk@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<mfd@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<linux-phy@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-pm@vger.kernel.org>
References: <20261213100421.907799-1-tanure@linux.com>
 <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
 <20261216154650.1406363-1-tanure@linux.com>
 <3c37af9a-220e-4fc5-8db5-e8a228dc0e1d@linaro.org>
Content-Language: en-US
In-Reply-To: <3c37af9a-220e-4fc5-8db5-e8a228dc0e1d@linaro.org>
X-ClientProxiedBy: CAS1.indiv.local (172.16.1.1) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797892182; h=from:to:subject:date;
 bh=OtnAaM+WvoXIDR2Vmn7TfpXsfLugw4bB7nZcjXEzx88=;
 b=GEadZxuMk32toQmwRBPfMSD+kBe1mdQ5i64sNg43iREmmQveM4DVPtDE6O83QGi+ZWNNJbVUKzq8tA+xCkK4j7B2/HvnA3HQnJweHQS8l3Kc3Z2nI/bSnZsbPNJ5dtAyL7BD2lIdRlQS+Uxc8cnDnHOywu2qdFq3drC6wL0b9j6+ULwv4rdS5wXsc1nteLO0nVKxK9gErLWcvDDLHOsew6VcqkJGCJ5E5iA/cnjYxO71suwtBU0UlnTIi4Lj/8zTNgVd8hpKM9dBblTZXdkw/sP+nP3Gyk45HTU6vV9bfZMryZDRpAgiKe2JUvZBihckgGyQKo9OVxUzez3SvuYCUQ==
x-ovh-tracer-id: 12130445596793245036
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFas81Bv4eovNunLCRFcQXoNrVJHDp7LEz21k/RslaqMnWDhnEkyU8QdYN9wiMlQrZ9RDLOQewAaHgbj4y13beO+J0qMS0XCZqgqQpfOdxdQU0eZILa3S4Qq/dOFii+wG5qOpbRUtQYzrUa/T3I8cdnC9ZGDnQPxHhiLwljLjQRKzS4E/MiDz8TyAlnk+ZWd8jpTpw7TMTVYwOoBtsulYck20/cbk0ne7NnpY0yOuDOXZgGp46+lSQimS0n0PHdTU4PADtVV1fWUVRBsVKF2uOSKPwKRq6HU6KVl97J7CJEf4PC+agRp04y6pvfc9nT1bhYDHAUGVQY5w3xeBURk/xPnPUGjHFnDayPkBbSydd4PQyT3eXXdJCnpTgetbhvYrMkiHFgIx+aJlO5DcFl1rmDx/GLUlp7aGPmvlFZujl+ZqQ5AwEiBPkrjL4moosMmyJLlV6z8k6pLQewtrOXM36hPokLDLJn2ktAuLOiV2sWSlpCDhqf6jOGimJZYI7HXKGXuOnm7jXhtnfaVDagVyvmDFtbQvjrorL90+6sJ6irylSJRKzyMkggz5eevQ1sEFjQ6XZoVhdEozlPZ6M6GqpTqO6QA8tPa3XDDB/wD300DkPP8Blbp+b5cl3w92k/WxuWybpp4erIo+z+P2GG1MI/GyxZ6LCL9Rr8beEis4Plew
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_142947_146518_01A5418E 
X-CRM114-Status: GOOD (  20.93  )
X-Spam-Score: -1.7 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTcvMjYgMDk6NDgsIE5laWwgQXJtc3Ryb25nIHdyb3RlOgo+IE9uIDEyLzE2LzI2IDE2
OjQ2LCBMdWNhcyBUYW51cmUgd3JvdGU6Cj4+IEhpIE5laWwsCj4+Cj4+IE9uIDEyLzE0LzI2IDA5
OjUxLCBOZWlsIEFybXN0cm9uZyB3cm90ZToKPj4+IEl0IHdvdWxkIGJlIGJldHRlciB0byByZXVz
ZSB0aGUgY3VycmVudCBkcm0vbWVzb24gYnkgbWFraW5nIGl0IG1vcmUKPj4+IG1vZHVsYXIsIHRy
eSB0byBtb3ZlIHRoZSBjdXJyZW50IEdYL0cxMiBjb2RlIGludG8gY2FsbGJhY2tzIGFuZAo+Pj4g
aW1wbGVtZW50Cj4+PiB0aGUgVDcgd2l0aCB0aGlzLgo+Pgo+PiBPSywgSSB3aWxsIGRvIHRoYXQu
IEkgY29tcGFyZWQgdGhlIHJlZ2lzdGVyczogb2YgdGhlIDgxIFZQVSByZWdpc3RlcnMgaW4KPj4g
dGhlIFQ3IGRyaXZlciB0aGF0IG1lc29uX3JlZ2lzdGVycy5oIGFsc28gZGVmaW5lcywgNzkgaGF2
ZSB0aGUgc2FtZQo+PiBhZGRyZXNzIGFzIG9uIEcxMkEuIE9ubHkgdGhlIHR3byBPU0Qgc2NhbGVy
IGNvbnRyb2wgcmVnaXN0ZXJzIG1vdmVkLiBTbwo+PiBtb3N0IG9mIHRoZSBUNyBWUFUgY29kZSBp
cyBhbHJlYWR5IGluIGRybS9tZXNvbiwgYW5kIHRoZSBUNyBwYXJ0IGJlY29tZXMKPj4gc21hbGw6
IHRoZSBlbmNvZGVyIHJvdXRpbmcgdGhyb3VnaCB0aGUgc2VjdXJlIG1vbml0b3IsIHRoZSBwZXIt
T1NECj4+IGNvbG91ciBtYXRyaXgsIHRoZSBPU0QgYmxlbmQgYW5kIHNjYWxlciBzZXR1cCwgYW5k
IHRoZSB2aWRlbyBjbG9ja3MKPj4gdGhyb3VnaCBDQ0YuCj4+Cj4+IE15IHBsYW46Cj4+IDEuIEEg
cmVmYWN0b3Igd2l0aCBubyBmdW5jdGlvbmFsIGNoYW5nZTogYSBwZXItU29DIG9wcyBzdHJ1Y3R1
cmUgaW4gdGhlCj4+IMKgwqDCoCBtYXRjaCBkYXRhIHJlcGxhY2VzIHRoZSBtZXNvbl92cHVfaXNf
Y29tcGF0aWJsZSgpIGNoZWNrcyBpbiB0aGUKPj4gwqDCoMKgIHBsYW5lLCBDUlRDLCBWSVUsIFZQ
UCBhbmQgSERNSSBlbmNvZGVyIGNvZGUuIEkgY2FuIHRlc3QgRzEyIG9uIGEgVklNMwo+PiDCoMKg
wqAgKEcxMkIpLiBJIGhhdmUgbm8gR1ggYm9hcmQsIHNvIEkgd291bGQgbmVlZCBoZWxwIHRvIHRl
c3QgR1hCQiwgR1hMCj4+IMKgwqDCoCBhbmQgR1hNLgo+PiAyLiBUNyBWUFUgc3VwcG9ydCBhcyBv
bmUgbW9yZSBzZXQgb2YgY2FsbGJhY2tzLgo+IAo+IEdyZWF0IHBsYW4KPiAKPj4KPj4gSSB3b3Vs
ZCBiYXNlIHRoaXMgb24gUm9uYWxkJ3MgQ0NGIHNlcmllcywgYmVjYXVzZSBpdCBhbHNvIGNoYW5n
ZXMKPj4gbWVzb25fZHJ2LmMsIG1lc29uX3ZjbGsuYyBhbmQgdGhlIFZQVSBiaW5kaW5nLiBJcyB0
aGF0IGZpbmUgd2l0aCB5b3UsIG9yCj4+IHNob3VsZCBJIHdhaXQgdW50aWwgaXQgaXMgbWVyZ2Vk
Pwo+IAo+IFN5bmMgd2l0aCBSb25hbGQsIGl0J3MgZmluZSB0byByZWJhc2Ugb24gcGVuZGluZyBw
YXRjaGVzCj4gCj4+Cj4+PiBTZXBhcmF0ZSBub2RlcywgYXMgdG9kYXkgZm9yIEdYL0cxMi4KPj4K
Pj4gT0suIFRoZSBUNyBIRE1JIHRyYW5zbWl0dGVyIGJlY29tZXMgaXRzIG93biBub2RlIGFuZCBh
IGRybV9icmlkZ2UgZHJpdmVyCj4+IChEUk1fQlJJREdFX09QX0hETUkpLCBsaW5rZWQgdG8gVlBV
IHBvcnQgMSBhbmQgdG8gYW4gaGRtaS1jb25uZWN0b3IKPj4gbm9kZS4gVGhlIEhETUkgUExMIGFu
ZCB2aWRlbyBjbG9jayBzZXR1cCBzdGF5cyBvbiB0aGUgVlBVIHNpZGUsIGFzCj4+IG1lc29uX2Vu
Y29kZXJfaGRtaSBkb2VzIHRvZGF5Lgo+Pgo+PiBPdGhlciBjaGFuZ2VzIGZvciB0aGUgbmV4dCB2
ZXJzaW9uOgo+PiAtIFRoZSBUNyBIRE1JIFRYIFBIWSBoYXMgaXRzIG93biByZWdpc3RlciBibG9j
ayBpbiB0aGUgYW5hbG9nIGNvbnRyb2wKPj4gwqDCoCBhcmVhLCBhY2Nlc3NlZCBieSBNTUlPLCBz
byBJIHdvdWxkIGtlZXAgaXQgYXMgYSBzZXBhcmF0ZSBQSFkgZHJpdmVyLgo+PiDCoMKgIElmIHlv
dSBhbmQgTWFydGluIHByZWZlciBpdCBpbnNpZGUgcGh5LW1lc29uLWhkbWktdHguYyBvbmNlIFJv
bmFsZCdzCj4+IMKgwqAgc2VyaWVzIGxhbmRzLCBJIGNhbiBtb3ZlIGl0IHRoZXJlLgo+IAo+IE9L
IGZvciBhIHNlcGFyYXRlIHBoeSBpZiBpdCBkb2Vzbid0IGR1cGxpY2F0ZSB0b28gbXVjaCBjb2Rl
Cj4gCgpATHVjYXMsCgpJIHRoaW5rIGl0IHNob3VsZCBiZSBhbiBhbmFjdHJsIHN5c2NvbiBmb3Ig
UzQvVDcgUEhZcy4KCgpATmVpbCwKCkZvciB2NyBjYW4gSSBzZW5kIHNvbWV0aGluZyBzaW1pbGFy
IHRvIHY1IFswXSBidXQgd2l0aCBhIHJlZyBvbiBEVApiaW5kaW5nLiBTbyBpdCB3b3VsZCBrZWVw
IGNvbnNpc3RlbmN5IGZyb20gbWVzb244IHRvIG5ld2VyIFNvQ3MuCgpbMF0KaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvYWxsLzIwMjYxMTI3LW1lc29uLWRybS1jcmVhdGUtaGRtaXR4LXBoeS12NS0w
LTg4YzQzZWI5NTQ2OEBhbGllbC5mci8KCj4+IC0gVGhlIGNsb2NrIHBhdGNoZXMgKEhETUkgUExM
IGZpeCwgdmlkZW8sIFZQVSBhbmQgSERNSSBUWCBjbG9ja3MpIGdvIHRvCj4+IMKgwqAgdGhlaXIg
b3duIHNlcmllcy4gTXkgdmlkLXBsbC1kaXYgcGF0Y2ggZG9lcyB0aGUgc2FtZSBhcyBSb25hbGQn
cwo+PiDCoMKgIDAzLzE4LCBzbyBJIGRyb3AgaXQgYW5kIHVzZSBoaXMuCj4+IC0gVGhlIGN1cnNv
ciBwbGFuZSBjb21lcyBsYXRlciwgYXMgYSBzZXBhcmF0ZSBwYXRjaC4KPiAKPiBJIG1lcmdlZCBh
IHBhdGNoc2V0IGFkZGluZyBPU0QyIGZvciBHMTIgb24gZHJtLW1pc2MtbmVjdCB3aGljaCBjYW4g
YmUKPiB1c2VkIGFzIGN1cnNvciBwbGFuZSwKPiBiYXNlIHlvdXIgY29kZSBvbiB0aGlzIHRyZWUu
Cj4gCj4gTmVpbAo+IAo+Pgo+PiBUaGFua3MsCj4+IEx1Y2FzCj4gCgoKLS0gCkJlc3QgcmVnYXJk
cywKUm9uYWxkCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1h
bWxvZ2ljCg==
