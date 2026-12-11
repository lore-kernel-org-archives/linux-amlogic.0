Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6639606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 15:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q13NNQMT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xSKWrxFf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cpbty143hndP0N5bHcU/fiF+KPGUy8+SFMKghMGHOrk=; b=Q13NNQMTWPRHr5Xg8pGtVadop+
	hZveYAmD2rLCZonbivq2euS602IZTK4FcKwD7cmr46bJpS7Owu1UO7tU2/n/mPE770fBFKK0baQUx
	tXWUIUfGi2QN8tLcDBpjhSnKONQ9fQwgzghi2maeW1RnyGDFeKJIBr7/YDtC/SikmYyrMe2iC2S6x
	uw8tM+34DKgcx4RKScY9ghhGBEsBUSyeSK/Q+0uV+iQUXF5RVfNmyDc+OEizzlSisP1tiebksXJzH
	bXexc7YVa2k5aubSgjP83rJeVUk+Htu4EbzfMlepNPqTx9XhuKsHn68WaEw9gSGymTH7ypJgWG3UG
	pl/hcylA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2BJ-0000000161X-0I0Z;
	Fri, 11 Dec 2026 15:05:09 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2BG-000000015yj-2MjH
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 15:05:08 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8063785e9.3
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 07:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797001504; x=1797606304; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=;
        b=xSKWrxFfynGuPNDN1elj0X5W0w/997gnPkVBxMT2C+hYf8+V5VUWL4wgXRsKnjvHWF
         3Na4AYnRYcqsnfoSAUN3NPsvn2f1IAKUTxEdYzThQCShDksksm2YCzcrrybZWYzIbu00
         OsvVC8VJNoksa3D8y618Ft6k0Gv5NIz/QceSIN4ksW73TZ03Sms9jQgUBrziRp5Vtbde
         PiI80xsX/8kUmKbXUrFB1gtKjnUgeTnGxwPZqmFksQksm9cBP1wA0yOMqoeEVgO4GBux
         TVvU+furtnVxXGplIubuWICxanIMhyCDZrNbrm0a+17I1Y5zb6g3CywQ+c8JMUe3sNM/
         IfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001504; x=1797606304;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=;
        b=MmMUB02Ju2mdCd3X6N/3RQb6f8j8eADFKRjsJ1sesLArm3HzWNm5tmvvkZ6hJENAaF
         YAEQkEyx8Z0045HO8qq0JMe3j9ierDaxnLdqRMd2YS1RvCmXv5dxb8wOZNVtnZqMVoWE
         EEnUBJ3C8rxJcZTOXoLcpI0A1I4ZGgoW7GI6zWw0UlXXDqcL+lnBxHcw2J/6GdjGnCcB
         SBPDc50IKZxRQIiR3XVFJIE/gCl4vR2Ml78/ZHcExTRR22FnLlqkIgqAQvMrs14ryXUq
         AGri+SUcLzNn/xxxho5eJFwK6Q21xGNKc2CFIQsaNJMOBz+6QKwUX5AZe9E+J+uYy/+R
         crZQ==
X-Forwarded-Encrypted: i=1; AL+hErEDWcrBqayJKeivZ8NTTESHNqpPocyPtTelNCY8Ng35lBe/pbnJrWcQKUIQ7ky7NmUAKvdnDvglvQfVD+w3@lists.infradead.org
X-Gm-Message-State: APuU4Z8lHL0WpUwAxD4mMPUuQZZFFpHEz0Uph/UF8QtWKbJ0JOdFDIKA
	HwheE4mUL9Egt/uVQHbekiucbzVLtsggglZpDMtHKUm0Lh6bf9udyuDSzqsvwx5o+2E=
X-Gm-Gg: AZFdTZcvZj4w/M6Wz0oUjps4zniQi1Oqj4OxmtQjoctVrqlOg+3yuJYo8KBRjEIyxSr
	jtDoBpYNol+SxarK0FqUWU5jTvf293ZhAd1uDD/zBSV8o4e1HdNZ5+hxxm/o+5eM67eEj/Qqs8B
	48D+UiePDt8xAqXwzc3vQE8NvTIQT3utYN6wwmAGkXMj4RCmtLOo1UqQ3D9Noza16r9WMagZ7Zl
	BUiuoMqKksu9Ur7FpnErxLBZT4GpzhPkqkLAq2yPjvmyAM9q0s4gECJTNiSnrwxjGXNmvUIw/lB
	zCaoFFR4mmEf6UbqZTHrafE7vzbax9a8n5LY/gdrfgbjEBVAezDziWNSpLpxYDnQslNZS4CQyDQ
	qb6bR5YjLjPBNJ7LAQP1m8oqdfLnvPjaipDvugEExySIDQTlhu6bgL/NEfjESUgRiCmDV23iIXi
	Hc20/rqxWV8psyY8VeXw2nD9kDm/CgKwpXCDOcl1sczaWBDYrrfdkF+2KgaRpCdXbqetpwuQlGq
	ndJsMcrCft4gWkfS1yKi8y/q7D5VyACNHTUpS6XJ7XkLKlLVLOHCgKGuF63r4vQL9n2tCoi7dHx
	YGdDlsDBydW5FrDDd7Dkno0ScemqJSvWGCTg3Wf3Z8tclACPNZkqLOmSnYWGciLS6iAPRnUZk9w
	c22wAaAztugAU/zG/AJXvL/aB+zE=
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bc27a3fcc4mr55637985e9.30.1797001504130;
        Fri, 11 Dec 2026 07:05:04 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2? ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm53044615e9.12.2026.12.11.07.05.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:05:03 -0800 (PST)
Message-ID: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
Date: Fri, 11 Dec 2026 16:05:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_070506_891735_E4CCE776 
X-CRM114-Status: GOOD (  20.78  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTEvMjYgMTU6MzYsIFVsZiBIYW5zc29uIHdyb3RlOgo+IE9uIFR1ZSwgRGVjIDEsIDIw
MjYgYXQgOToxNOKAr1BNIFJvbmFsZCBDbGF2ZWF1IHZpYSBCNCBSZWxheQo+IDxkZXZudWxsK2xp
bnV4LWtlcm5lbC1kZXYuYWxpZWwuZnJAa2VybmVsLm9yZz4gd3JvdGU6Cj4+Cj4+IEZyb206IFJv
bmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgo+Pgo+PiBXaGVuIGEgcG93
ZXIgZG9tYWluIGlzIGZvdW5kIGFscmVhZHkgcG93ZXJlZCBvbiBhdCBwcm9iZSB0aW1lICh0eXBp
Y2FsbHkKPj4gdGhlIFZQVSBkb21haW4gbGVmdCBlbmFibGVkIGJ5IHRoZSBib290bG9hZGVyKSwg
dGhlIGRyaXZlciByZWdpc3RlcnMgdGhlCj4+IGdlbnBkIGluIHRoZSBPTiBzdGF0ZSB3aXRoIEdF
TlBEX0ZMQUdfQUxXQVlTX09OIGFuZCBuZXZlciBjYWxscwo+PiBtZXNvbl9lZV9wd3JjX29uKCku
IEFzIGEgcmVzdWx0LCB0aGUgbWVtb3J5IHBvd2VyLWRvd24gYml0cyBvZiB0aGUgZG9tYWluCj4+
IGFyZSBub3QgdG91Y2hlZC4KPj4KPj4gcHdyY19lZV9pc19wb3dlcmVkX29mZigpIG9ubHkgY2hl
Y2tzIHRoZSB0b3AtbGV2ZWwgc2xlZXAgYml0LCBzbyBhCj4+IGJvb3Rsb2FkZXIgdGhhdCBlbmFi
bGVkIHRoZSBWUFUgd2l0aG91dCB3YWtpbmcgZXZlcnkgbWVtb3J5IGJsb2NrCj4+IGxlYXZlcyB0
aG9zZSBtZW1vcmllcyBwb3dlcmVkIGRvd24sIGFuZCBub3RoaW5nIGluIHRoZSBnZW5wZCBmcmFt
ZXdvcmsKPj4gd2lsbCB3YWtlIHRoZW0gc2luY2UgcG1fcnVudGltZV9yZXN1bWVfYW5kX2dldCgp
IGlzIGEgbm8tb3AgZm9yIGFuCj4+IGFsd2F5cy1vbiBkb21haW4uCj4+Cj4+IFRoaXMgaXMgYSBw
cmVwYXJhdG9yeSBjaGFuZ2U6IGEgZm9sbG93aW5nIHBhdGNoIGRyb3BzIHRoZSBleHBsaWNpdAo+
PiBISElfTUVNX1BEX1JFRzAgd3JpdGUgZnJvbSB0aGUgbWVzb25fZHdfaGRtaSBkcml2ZXIsIHdo
aWNoIHJlbGllcyBvbiB0aGUKPj4gcG93ZXIgZG9tYWluIHRvIHBvd2VyIHRoZSBIRE1JVFggbWVt
b3J5Lgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRl
dkBhbGllbC5mcj4KPiAKPiBUaGlzIGxvb2tzIGxpa2UgYSBzdGFuZGFsb25lIGltcHJvdmVtZW50
IGZvciB0aGUgcG1kb21haW4gZHJpdmVyIHRoYXQKPiBJIGNvdWxkIHBpY2sgdXAgZm9yIHY3LjU/
IFBsZWFzZSBsZXQgbWUga25vdyBpZiB5b3Ugd2FudCBtZSB0byBxdWV1ZQo+IHRoaXMuCgpZZXMg
cGxlYXNlIHF1ZXVlIGl0LCBhbmQgYWRkIG15OgpSZXZpZXdlZC1ieTogTmVpbCBBcm1zdHJvbmcg
PG5laWwuYXJtc3Ryb25nQGxpbmFyby5vcmc+CgpUaGFua3MsCk5laWwKCj4gCj4gS2luZCByZWdh
cmRzCj4gVWZmZQo+IAo+IAo+PiAtLS0KPj4gICBkcml2ZXJzL3BtZG9tYWluL2FtbG9naWMvbWVz
b24tZWUtcHdyYy5jIHwgMTkgKysrKysrKysrKysrKystLS0tLQo+PiAgIDEgZmlsZSBjaGFuZ2Vk
LCAxNCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQo+Pgo+PiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9wbWRvbWFpbi9hbWxvZ2ljL21lc29uLWVlLXB3cmMuYyBiL2RyaXZlcnMvcG1kb21haW4v
YW1sb2dpYy9tZXNvbi1lZS1wd3JjLmMKPj4gaW5kZXggMzM4ZjcwZDc3YmYwLi5iM2FlNWNkN2Jl
YTggMTAwNjQ0Cj4+IC0tLSBhL2RyaXZlcnMvcG1kb21haW4vYW1sb2dpYy9tZXNvbi1lZS1wd3Jj
LmMKPj4gKysrIGIvZHJpdmVycy9wbWRvbWFpbi9hbWxvZ2ljL21lc29uLWVlLXB3cmMuYwo+PiBA
QCAtMzkyLDExICszOTIsMjEgQEAgc3RhdGljIGludCBtZXNvbl9lZV9wd3JjX29mZihzdHJ1Y3Qg
Z2VuZXJpY19wbV9kb21haW4gKmRvbWFpbikKPj4gICAgICAgICAgcmV0dXJuIDA7Cj4+ICAgfQo+
Pgo+PiArc3RhdGljIHZvaWQgbWVzb25fZWVfcHdyY19tZW1fcG93ZXJfdXAoc3RydWN0IG1lc29u
X2VlX3B3cmNfZG9tYWluICpkb20pCj4+ICt7Cj4+ICsgICAgICAgaW50IGk7Cj4+ICsKPj4gKyAg
ICAgICBmb3IgKGkgPSAwOyBpIDwgZG9tLT5kZXNjLm1lbV9wZF9jb3VudDsgaSsrKQo+PiArICAg
ICAgICAgICAgICAgcmVnbWFwX3VwZGF0ZV9iaXRzKGRvbS0+cHdyYy0+cmVnbWFwX2hoaSwKPj4g
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBkb20tPmRlc2MubWVtX3BkW2ldLnJl
ZywKPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBkb20tPmRlc2MubWVtX3Bk
W2ldLm1hc2ssIDApOwo+PiArfQo+PiArCj4+ICAgc3RhdGljIGludCBtZXNvbl9lZV9wd3JjX29u
KHN0cnVjdCBnZW5lcmljX3BtX2RvbWFpbiAqZG9tYWluKQo+PiAgIHsKPj4gICAgICAgICAgc3Ry
dWN0IG1lc29uX2VlX3B3cmNfZG9tYWluICpwd3JjX2RvbWFpbiA9Cj4+ICAgICAgICAgICAgICAg
ICAgY29udGFpbmVyX29mKGRvbWFpbiwgc3RydWN0IG1lc29uX2VlX3B3cmNfZG9tYWluLCBiYXNl
KTsKPj4gLSAgICAgICBpbnQgaSwgcmV0Owo+PiArICAgICAgIGludCByZXQ7Cj4+Cj4+ICAgICAg
ICAgIGlmIChwd3JjX2RvbWFpbi0+ZGVzYy50b3BfcGQpCj4+ICAgICAgICAgICAgICAgICAgcmVn
bWFwX3VwZGF0ZV9iaXRzKHB3cmNfZG9tYWluLT5wd3JjLT5yZWdtYXBfYW8sCj4+IEBAIC00MDQs
MTAgKzQxNCw3IEBAIHN0YXRpYyBpbnQgbWVzb25fZWVfcHdyY19vbihzdHJ1Y3QgZ2VuZXJpY19w
bV9kb21haW4gKmRvbWFpbikKPj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
cHdyY19kb21haW4tPmRlc2MudG9wX3BkLT5zbGVlcF9tYXNrLCAwKTsKPj4gICAgICAgICAgdWRl
bGF5KDIwKTsKPj4KPj4gLSAgICAgICBmb3IgKGkgPSAwIDsgaSA8IHB3cmNfZG9tYWluLT5kZXNj
Lm1lbV9wZF9jb3VudCA7ICsraSkKPj4gLSAgICAgICAgICAgICAgIHJlZ21hcF91cGRhdGVfYml0
cyhwd3JjX2RvbWFpbi0+cHdyYy0+cmVnbWFwX2hoaSwKPj4gLSAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBwd3JjX2RvbWFpbi0+ZGVzYy5tZW1fcGRbaV0ucmVnLAo+PiAtICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHB3cmNfZG9tYWluLT5kZXNjLm1lbV9wZFtpXS5t
YXNrLCAwKTsKPj4gKyAgICAgICBtZXNvbl9lZV9wd3JjX21lbV9wb3dlcl91cChwd3JjX2RvbWFp
bik7Cj4+Cj4+ICAgICAgICAgIHVkZWxheSgyMCk7Cj4+Cj4+IEBAIC00NzgsNiArNDg1LDggQEAg
c3RhdGljIGludCBtZXNvbl9lZV9wd3JjX2luaXRfZG9tYWluKHN0cnVjdCBwbGF0Zm9ybV9kZXZp
Y2UgKnBkZXYsCj4+ICAgICAgICAgICAgKiBwcmVwYXJlL2VuYWJsZSBjb3VudGVycyB3b24ndCBi
ZSBpbiBzeW5jLgo+PiAgICAgICAgICAgICovCj4+ICAgICAgICAgIGlmIChkb20tPm51bV9jbGtz
ICYmIGRvbS0+ZGVzYy5pc19wb3dlcmVkX29mZiAmJiAhZG9tLT5kZXNjLmlzX3Bvd2VyZWRfb2Zm
KGRvbSkpIHsKPj4gKyAgICAgICAgICAgICAgIG1lc29uX2VlX3B3cmNfbWVtX3Bvd2VyX3VwKGRv
bSk7Cj4+ICsKPj4gICAgICAgICAgICAgICAgICByZXQgPSBjbGtfYnVsa19wcmVwYXJlX2VuYWJs
ZShkb20tPm51bV9jbGtzLCBkb20tPmNsa3MpOwo+PiAgICAgICAgICAgICAgICAgIGlmIChyZXQp
Cj4+ICAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gcmV0Owo+Pgo+PiAtLQo+PiAyLjU2
LjEKPj4KPj4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1h
bWxvZ2ljCg==
