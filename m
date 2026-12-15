Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BEF606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 08:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B4Vp4pOE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ykVI98Sx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r47VKXoIZ6EAxXiquFCq6HdGcvg61/lzMM4gyBD2lrw=; b=B4Vp4pOEoNn+SwtpfO6DzRDID8
	JtiP1VaYymdnhsLahKMhzR7TYcfGNf5yDiIujiqSIvUsk3w9/2xEOkkJ5cJi65p0Kyks7/2yyCnJQ
	gIhqUHl37veR3CNRzuIhryhYEBFMfKTeSHc/Vl+lc/2y5zQ8tN/9tI44jlwflO+lbJaBM78iEiStv
	pF7TPqByehLY6QMvn6IDYh/qJcwn6VJ7X93yWxOZhZRIom+2/SotZ8CrgQ3EByfow0ylW7x64bea7
	y9DdcZuXd7XkSi3tcBIR0eB5v2LcRowoDCWB4Xj1Wm9KeCvxwd4+JwaKeu57KqXZ8UqlyWZFY0GlL
	ziJVm91g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO5U-00000009vZc-1adW;
	Tue, 15 Dec 2026 08:40:44 +0000
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO5R-00000009vYT-3E92
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 08:40:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t7tEqqLEl5Z3PgPMcUC45vm/Dbl0DdIrka+nAEXjjwEtwoNvm7BMxBzx+BtsEZ1ZRBlmfVQq/e2b+U3arM3Q1FeSVenOGjNnBTE7NnNUFlRJpu1by7mw4N/cAxacrqRpleSgmC0zq+Cb7kIgxU1L7YjJkXriYuVUQX1MpZJjyYQjG4Y1jnlJOANRlEidCdKgBmvBLjQIOBPoSX1dAsOluXDuzGVq7bekeEUC6B07ftvrK6KyRq35EUVWs7TnT2IPMYFtuSP3XsdxYV4KQ+RR3RH0CoT86cLaehB6r7hr1ek0a3UgUY01vMS8HffR2cYIjKusyCUssIwtMSAgLaCJUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tX1nG+OvarxHizy7MsyTUjqqe72+8jtMyggNzWWLKeg=;
 b=avn5ioDfoeFneHc34Y2nLTtiSQz6WQk4vcKVRMVGHdnoxjsX0rVU2bDBAmKZgKo+i2L3rCrP3YkmowIhCdqE5p8fM9NsQnnDTyxzFHPwGmhwWw+5xxD962EKCxKaXkPUcI/yeItTTj9oIw+xtrSPoxIZMovBGBW2ElXhduHPcp7SvWHU5H1Pc+DhCMSt0YoRQjcj0sSSysEnFs6rJwHdY4EbsbxfVZ8osgX9wXk6Urnch6NcNrk78RqP4S0byhal8oBYKlIarwJ9zYECixutE2+yqdx19ygg+A/qiIWwtzHQyf0ji4b+EgkFg8MwQjFhDPzuQt2FBL/hljxzZu8sRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tX1nG+OvarxHizy7MsyTUjqqe72+8jtMyggNzWWLKeg=;
 b=ykVI98SxfrY4I1jPVJk7JKmmwaROm5fYSNMEfn4WPa2XEe5EOLSe9YPgFCoX7Avv7SSyeYxrs8CcrDv5VT9XiUpYikFVvOeEoS6vhgHKJt1lCm3C7aH/0sFhaxMG5+FVg7Uz5ReDk1ckNVYiqdhBT38yAXolHrkduRR5g8j7LCjPmE6Y4R6ueqcF0xGeSDH1r0/DbnlEVghok+KZp6uWT6RjoNELMeovJIVH+CaMC3yn6KO+mvGmR6dKkOHll9099LXQezxR1sFoafuj5dq0ADpLNDnDlprDluqAJY0YPUm2u2AUclgXrzSjAKoYnIV9xAg6booe8m+55D9Mwqt7tQ==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KUXPR03MB10526.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 08:40:35 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:40:35 +0000
Message-ID: <e1c93d57-09f6-4fbe-86f8-6a0a753678ca@amlogic.com>
Date: Tue, 15 Dec 2026 16:40:33 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 08/14] clk: meson: gxbb: Model the PLL pre-divider
 as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260942@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260942@kernel.org>
X-ClientProxiedBy: SI3PR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:4:297::6) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KUXPR03MB10526:EE_
X-MS-PublicTrafficType: Email
client-request-id: b92eb186-7a2e-4375-b783-1ee70a82ff31
request-id: df5fe4af-fa25-4b55-4b8e-08df5a871625
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|10067099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261021123027099003|261009223027099003|4143699003|11063799006|22082099003|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info: O7O3FtUkHQ/jJ+/SXXjy5tKMAkfBtoKVirlvfF9yfUb4G+gbxZ17R+EaLK3XemCi48vSX8s0FpoAtJlFi6DexstqD2lIrIJFi/APKewdzAaam4QDkH3lLySkKQaipBHQtFbRXCjHCx/ArBDqSEfGLfBUnOxrfU2xrTGUjNXynXKSrThr2WSOvUrTZNC5YvPHX1Gf5C3wgGFjCnXo48SKvZ3CkH+ofiD/WdK43qXYdrG/YavS4bB1/XGUKCtalpS9ltMP6+y9KiG3PrNcJB9Fw7Xe20wrppfGZEO+CVsScOW7SdEug90K5sn9OtLSy2IItlmpCPY6TQd6yXP1jzY6USxrB0uFIMyegJHF27m58Pk48iUsGT3jWyFE8K86tRSPu4VYfX//dGuC9otL8oXmvL6V5zwPNZgATByi2Tylfeab4MuaHt3mWXIRlTq10czv/w8T1pAizaUntC+lTHJA2xxykbKqPHM+dV5ylmGYnxF2aIWjSV/1NtVISUQl8W018gHo9TvX+YvxVJT1zJr5eI4dmmNvoq7sRiaw8zys/inpfN4Hz/Oo8zEyFO0fR01ez2260njYMZ5C3i8y8jdCbTdOFH9JgCilEQk4QtHYlF4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(22082099003)(56012099006)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2xGL0YwYS8vUTM5OHZpeTNtUEkwK3dpNEkyTFg0WjRqb3FYT0RiSVlPVlVB?=
 =?utf-8?B?TFc2czFmK3F6UHQySWtlbitJVmVsWHF0bkpQMnBUR0g3OVg1aC94cFBCNjIy?=
 =?utf-8?B?amJsT0lUT0owcWxTNy9LTlowS3k2ays0TmhEcTJxWHZDQXJYVllEeTBaNTg4?=
 =?utf-8?B?OEtMZEJ1eEtxcXpwdGE2ODQzRUp5dHIvem1rZU0wZ1Q5N3V4ZFFkbC9Yd1BZ?=
 =?utf-8?B?dEVJcnkraEtjeFRvWFZYbi9rWE40aVF2ZHh4TWNvNnE4cllKWEJkQUtuRlZ5?=
 =?utf-8?B?YkR6TkhPcGQ2dTdsSDNjcUl5WkM5UzRZTWgycmZINnJ6QnZMeXBqSFJmYzZG?=
 =?utf-8?B?ZXFhUUp5dnE0L2RYLzkrNWgzek5xNkFKWXNSZXBaMGZ3VWZUcHhaRGh6QklN?=
 =?utf-8?B?bkp4WmI3WDhLQ0NPY2h0QVBvVy80bjJIcGIxWXZmTmVFTFE5Q3ZQQ0VMSVZZ?=
 =?utf-8?B?TkcvMjJSai9qcWNreXZkbWtubmpYemVjT1h3N3N0QzR4OWxCd3NkWXJQcUxj?=
 =?utf-8?B?aWxZa1BsUmlGcEkzUEwyQUU5QkNEdzB0bXY1K29qTWwybUpOcnE2dnVjUnAy?=
 =?utf-8?B?MTZkWHdISnhYK2ZOcURYZ0lCWE9XTWFrd1QzdytoVHdpeUp3UHRuWWc0Yy9Z?=
 =?utf-8?B?aVBxNE5kcm5IYVgrdmkzNlpXRUxDQkppOXRkYUdDR0c5bWlJUldRaXo4WHkv?=
 =?utf-8?B?MEFVbit0WHZtK1ZuVEIrR3E3ZnZ2emdvOGZZSnFHQ3VGYUZhRjBHRXN2bnU5?=
 =?utf-8?B?T0FYaVRHeFNycWNmM3lDYjlYSmNna0t1SkhYbXBYZVBCN2xXcWovWVp0OUZo?=
 =?utf-8?B?Yk1yM2VWdG15eEU0aWl3MHY5bTFZeXdQRDB4dFVMdzYwVGo4WUNnWnFyUlM5?=
 =?utf-8?B?VURYTFE0aDFZMXo5R2xuaDFLd1dHUjkySXZ2SXEvTGpWWms2L0pLd1JiOVJX?=
 =?utf-8?B?UGMyQ1R2UWZVY0I3emlJYVViVlFYOGptUGREQ1ZmMzFkWHZFam1uNElCUFR6?=
 =?utf-8?B?cUlqMnFmZzlPdi9GWWgraFdZOHlmQUtNR21IeGNoRGdGTC9ZL1YrWmZXc1F6?=
 =?utf-8?B?Q1U1RXpCcXhFYjVVWkFpREpkd29jZExVQklYMFB0VjhwSFRTYVQzcko5NlFY?=
 =?utf-8?B?UGZ2SlhmbTNzVVoxemorMXhKd3lXZVlTd0NEUmRGbHB2Q0lGNE05U3FvaG5m?=
 =?utf-8?B?Qm5LWVZSYkh4WEtlTDBNZ2E0TDF0Q3Z1L29FbC9ZL1RTSGJwZVdGOG9RSkxv?=
 =?utf-8?B?VFo0bGlyYnFwcisvclI4Q1lWQm4zTEN5ZmVtZnhwOFpBa3ErM1BVSXQwbFA3?=
 =?utf-8?B?NTJ2T3VvYVJMdk5sV053MVpobUJONHpBTFVZbjBGZDNPSHJmbDVLREg4YWZ0?=
 =?utf-8?B?azRkcjdLa3hlSkNPaUVoRnRWWVdSNWl5NktieVgrOTE0QTJDZ3ZJekQxdmph?=
 =?utf-8?B?em1ROXdFUTZGQ1JzaWpvVTRKdVhtYUE4RG1sSVduM2Rnc284SGp0TGdiMlJt?=
 =?utf-8?B?SDJMU1pIcmV1WUZORDE0WVFLa2ZMcmxodUhmN1Q5M01hS3dLTTRJazZpenpY?=
 =?utf-8?B?eVlDSU1kNHRBeU0wQnBOL1FycDI2RXg0UmNaWFozK1MrUlV1VjM0RG9zNEhY?=
 =?utf-8?B?ZnBOMm9JOE5WVWlOZE9FbFA2VXVpb3RwdDlubDE5RTVyNTNlVDJaZFJtY01k?=
 =?utf-8?B?VkdNWDVwOG15YkJqa0dPM1lLWmhEN2R0Vk9oamd3WXEyR1Y4UGU4NmUydkl3?=
 =?utf-8?B?NWRMcjJ3L1JZdXkxYWNZa05XU0w4YzVWYzl5SVg2bVE4OVltQnZmemFLVis5?=
 =?utf-8?B?TXp2VFR3ajEzcmVmbHFacVcrRFdOMTJsVC91dDY1MXJtV2oxZDdEVXFsMnhi?=
 =?utf-8?B?WDREYXBpNnAranc3a0IzUFlsQ0llS1hKTStLYWFKaWhlczZkQ29BN2ZEOHNF?=
 =?utf-8?B?MC9LNjhncXRmdGZZQkNQbnhjdTV1U1hMK1FUYjJhS0lwd1NFeUx3akZUekpa?=
 =?utf-8?B?cm9hZ0dOalYvMUFDYVFJOXVvQ1hWeDIrRWNUUXdKQ0s0WU1LNTlxY29UUGZq?=
 =?utf-8?B?eWsyQVZJOTJXWVM5NHpVQ0h1bTlNeEJJYXlRd0JIMjJnTSsvcWZZQmhJZ1Zo?=
 =?utf-8?B?MnBuUnFxbmtKc0ZSbW82OHpYellqRDYramhnOU9EZk11SDBYN2JzTnRnb3pB?=
 =?utf-8?B?bmt6OHV4SjV3S1I2ZE1GUndoc2h2KzFYZy9xMURGbGFzTHdjU2FiZURYdTdI?=
 =?utf-8?B?a1R2MFFhT3VyMCttQWpSM0VIaWxjSHBYNmN6aVFvWFdJekxianE0NUtaak15?=
 =?utf-8?B?THU3VjJqTlh4NllTY3ZBVEVVZGkrQ2Y3ZWI3bGJNYVZaY3BFbEJsdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df5fe4af-fa25-4b55-4b8e-08df5a871625
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:40:35.0328
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XA8RYZtACkWl/GEbLprZTyn0LvIYUS8j1tlL7HtzxXxKG3pNO0Nem4f10uFuleUIh9JLpQtyh4jyrrw6ooqcWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB10526
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004041_820048_E37322D3 
X-CRM114-Status: GOOD (  14.38  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzEwLzIwMjYgNzo0NiBQTSwgc2FzaGlrby1ib3RAa2VybmVsLm9yZyB3cm90ZToKPiBU
aGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAy
IHBvdGVudGlhbAo+IGlzc3VlcyB0byBjb25zaWRlcjoKPiAtIFtNZWRpdW1dIGNsazogbWVzb246
IGd4YmI6IEhETUkgcHJlLWRpdmlkZXJzIHVzZSBBTExPV19aRVJPIGluc3RlYWQgb2YKPiAgICBJ
TlZBTElEX1pFUk8KPiAtIFtMb3ddIGNsazogbWVzb246IGd4YmI6IHJlZHVuZGFudCBkdXBsaWNh
dGUgZ3hsX2dwMF9wcmVkaXYgY2xvY2sKPiAgICBkZWZpbml0aW9uCj4gLS0KPgo+IGNvbW1pdCAy
ZjExZGRjZDdiMjY2NDE4MjZlOWUzZmZjZDU0ZmI1M2U5OTBkYWM0Cj4gQXV0aG9yOiBKaWFuIEh1
IDxqaWFuLmh1QGFtbG9naWMuY29tPgo+Cj4gY2xrOiBtZXNvbjogZ3hiYjogTW9kZWwgdGhlIFBM
TCBwcmUtZGl2aWRlciBhcyBhIGRpdmlkZXIgY2xvY2sKPgo+IFRoaXMgY29tbWl0IHNwbGl0cyB0
aGUgUExMIHByZS1kaXZpZGVycyBvdXQgb2YgdGhlIEdYQkIgYW5kIEdYTCBQTEwgRENPCj4gZGVm
aW5pdGlvbnMgaW50byBzZXBhcmF0ZSByZWdtYXAgZGl2aWRlciBjbG9ja3MgYW5kIGNvbnZlcnRz
IHRoZSBHUDAgUExMCj4gcGFyYW1ldGVyIHRhYmxlcyB0byBwbGxfbXVsdF9yYW5nZSBkZXNjcmlw
dGlvbnMuCj4KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL21lc29uL2d4YmIuYyBiL2RyaXZl
cnMvY2xrL21lc29uL2d4YmIuYwo+PiBpbmRleCAyZDUxMjhjMGJmOWU2Li42OWJhMDZjMzY3ZjI0
IDEwMDY0NAo+PiAtLS0gYS9kcml2ZXJzL2Nsay9tZXNvbi9neGJiLmMKPj4gKysrIGIvZHJpdmVy
cy9jbGsvbWVzb24vZ3hiYi5jCj4gWyAuLi4gXQo+Cj4+IEBAIC0xOTIsNiArMjEwLDI5IEBAIHN0
YXRpYyBzdHJ1Y3QgY2xrX2ZpeGVkX2ZhY3RvciBneGJiX2hkbWlfcGxsX3ByZV9tdWx0ID0gewo+
PiAgICAgICAgfSwKPj4gICB9Owo+Pgo+PiArc3RhdGljIHN0cnVjdCBjbGtfcmVnbWFwIGd4YmJf
aGRtaV9wcmVkaXYgPSB7Cj4+ICsgICAgIC5kYXRhID0gJihzdHJ1Y3QgY2xrX3JlZ21hcF9kaXZf
ZGF0YSl7Cj4+ICsgICAgICAgICAgICAgLm9mZnNldCA9IEhISV9IRE1JX1BMTF9DTlRMLAo+PiAr
ICAgICAgICAgICAgIC5zaGlmdCAgPSA5LAo+PiArICAgICAgICAgICAgIC53aWR0aCAgPSA1LAo+
PiArICAgICAgICAgICAgIC8qIFRoZSBwcmUtZGl2aWRlcjogZGl2aWRlIGJ5IDEsIDQ4IE1IeiBp
bnB1dCAqLwo+PiArICAgICAgICAgICAgIC5mbGFncyAgPSBDTEtfRElWSURFUl9PTkVfQkFTRUQg
fCBDTEtfRElWSURFUl9BTExPV19aRVJPLAo+PiArICAgICB9LAo+IFsgLi4uIF0KPgo+PiArc3Rh
dGljIHN0cnVjdCBjbGtfcmVnbWFwIGd4bF9oZG1pX3ByZWRpdiA9IHsKPj4gKyAgICAgLmRhdGEg
PSAmKHN0cnVjdCBjbGtfcmVnbWFwX2Rpdl9kYXRhKXsKPj4gKyAgICAgICAgICAgICAub2Zmc2V0
ID0gSEhJX0hETUlfUExMX0NOVEwsCj4+ICsgICAgICAgICAgICAgLnNoaWZ0ICA9IDksCj4+ICsg
ICAgICAgICAgICAgLndpZHRoICA9IDUsCj4+ICsgICAgICAgICAgICAgLyoKPj4gKyAgICAgICAg
ICAgICAgKiBUaGUgcHJlLWRpdmlkZXI6IGRpdmlkZSBieSAxLCAyNCBNSHogaW5wdXQuCj4+ICsg
ICAgICAgICAgICAgICogVGhlIHNhbWUgYXBwbGllcyB0byBiZWxvdy4KPj4gKyAgICAgICAgICAg
ICAgKi8KPj4gKyAgICAgICAgICAgICAuZmxhZ3MgID0gQ0xLX0RJVklERVJfT05FX0JBU0VEIHwg
Q0xLX0RJVklERVJfQUxMT1dfWkVSTywKPj4gKyAgICAgfSwKPiBbU2V2ZXJpdHk6IE1lZGl1bV0K
PiBTaG91bGQgZ3hiYl9oZG1pX3ByZWRpdiBhbmQgZ3hsX2hkbWlfcHJlZGl2IHVzZSBDTEtfRElW
SURFUl9JTlZBTElEX1pFUk8KPiBpbnN0ZWFkIG9mIENMS19ESVZJREVSX0FMTE9XX1pFUk8/Cj4K
PiBXaXRoIENMS19ESVZJREVSX0FMTE9XX1pFUk8sIF9nZXRfZGl2KCkgdHVybnMgYW4gdW5pbml0
aWFsaXplZCB6ZXJvCj4gcHJlLWRpdmlkZXIgaW50byBhIGRpdmlkZS1ieS0xIGJ5cGFzcy4gIFdo
ZW4gSEhJX0hETUlfUExMX0NOVExbMTM6OV0gcmVhZHMKPiB6ZXJvIG91dCBvZiByZXNldCBiZWZv
cmUgdGhlIERSTSBkcml2ZXIgcHJvZ3JhbXMgdGhlIEhETUkgUExMLAo+IGRpdmlkZXJfcmVjYWxj
X3JhdGUoKSByZXBvcnRzIDQ4IE1IeiBvbiBHWEJCIG9yIDI0IE1IeiBvbiBHWEwgaW5zdGVhZCBv
Zgo+IDAgSHosIGFuZCBkaXZpZGVyX3JvX2RldGVybWluZV9yYXRlKCkgc3VjY2VlZHMgaW5zdGVh
ZCBvZiByZXR1cm5pbmcgLUVJTlZBTC4KPgo+IEJlZm9yZSB0aGlzIGNoYW5nZSwgbWVzb25fY2xr
X3BsbF9yZWNhbGNfcmF0ZSgpIHJldHVybmVkIDAgd2hlbiBuID09IDAsCj4gYW5kIG1lc29uX2hk
bWlfcGxsX3NldF9wYXJhbXMoKSBhbHdheXMgcHJvZ3JhbXMgTiA9IDEgKDB4MjAwKSByYXRoZXIg
dGhhbgo+IDAuICBFYXJsaWVyIGNvbW1pdCAiY2xrOiBkaXZpZGVyOiBBZGQgQ0xLX0RJVklERVJf
SU5WQUxJRF9aRVJPIGZsYWciIGluCj4gdGhpcyBzZXJpZXMgYWRkZWQgQ0xLX0RJVklERVJfSU5W
QUxJRF9aRVJPIGZvciB0aGlzIHJlc2V0IHN0YXRlLgoKClllcyzCoCBpdCBzaG91bGQgYmUgQ0xL
X0RJVklERVJfSU5WQUxJRF9aRVJPLgoKVGhpcyBpcyBteSBtaXN0YWtlOyBJIHdpbGwgZml4IGl0
LgoKPiBbIC4uLiBdCj4KPj4gK3N0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBneGJiX2dwMF9wcmVk
aXYgPSB7Cj4+ICsgICAgIC5kYXRhID0gJihzdHJ1Y3QgY2xrX3JlZ21hcF9kaXZfZGF0YSl7Cj4+
ICsgICAgICAgICAgICAgLm9mZnNldCA9IEhISV9HUDBfUExMX0NOVEwsCj4+ICsgICAgICAgICAg
ICAgLnNoaWZ0ICA9IDksCj4+ICsgICAgICAgICAgICAgLndpZHRoICA9IDUsCj4+ICsgICAgICAg
ICAgICAgLnRhYmxlICA9IGd4YmJfZ3AwX3BsbF9wcmVkaXZfZGl2X3RhYmxlLAo+PiArICAgICAg
ICAgICAgIC5mbGFncyA9IENMS19ESVZJREVSX0lOVkFMSURfWkVSTywKPj4gKyAgICAgfSwKPj4g
KyAgICAgLmh3LmluaXQgPSAmKHN0cnVjdCBjbGtfaW5pdF9kYXRhKXsKPj4gKyAgICAgICAgICAg
ICAubmFtZSA9ICJncDBfcHJlZGl2IiwKPj4gKyAgICAgICAgICAgICAub3BzID0gJmNsa19yZWdt
YXBfZGl2aWRlcl9vcHMsCj4+ICsgICAgICAgICAgICAgLnBhcmVudF9kYXRhID0gJihjb25zdCBz
dHJ1Y3QgY2xrX3BhcmVudF9kYXRhKSB7Cj4+ICsgICAgICAgICAgICAgICAgICAgICAuZndfbmFt
ZSA9ICJ4dGFsIiwKPj4gKyAgICAgICAgICAgICB9LAo+PiArICAgICAgICAgICAgIC5udW1fcGFy
ZW50cyA9IDEsCj4+ICsgICAgIH0sCj4+ICt9Owo+IFsgLi4uIF0KPgo+PiArc3RhdGljIHN0cnVj
dCBjbGtfcmVnbWFwIGd4bF9ncDBfcHJlZGl2ID0gewo+PiArICAgICAuZGF0YSA9ICYoc3RydWN0
IGNsa19yZWdtYXBfZGl2X2RhdGEpewo+PiArICAgICAgICAgICAgIC5vZmZzZXQgPSBISElfR1Aw
X1BMTF9DTlRMLAo+PiArICAgICAgICAgICAgIC5zaGlmdCAgPSA5LAo+PiArICAgICAgICAgICAg
IC53aWR0aCAgPSA1LAo+PiArICAgICAgICAgICAgIC50YWJsZSAgPSBneGJiX2dwMF9wbGxfcHJl
ZGl2X2Rpdl90YWJsZSwKPj4gKyAgICAgICAgICAgICAuZmxhZ3MgID0gQ0xLX0RJVklERVJfSU5W
QUxJRF9aRVJPLAo+PiArICAgICB9LAo+PiArICAgICAuaHcuaW5pdCA9ICYoc3RydWN0IGNsa19p
bml0X2RhdGEpewo+PiArICAgICAgICAgICAgIC5uYW1lID0gImdwMF9wcmVkaXYiLAo+PiArICAg
ICAgICAgICAgIC5vcHMgPSAmY2xrX3JlZ21hcF9kaXZpZGVyX29wcywKPj4gICAgICAgICAgICAg
ICAgLnBhcmVudF9kYXRhID0gJihjb25zdCBzdHJ1Y3QgY2xrX3BhcmVudF9kYXRhKSB7Cj4+ICAg
ICAgICAgICAgICAgICAgICAgICAgLmZ3X25hbWUgPSAieHRhbCIsCj4+ICAgICAgICAgICAgICAg
IH0sCj4+ICAgICAgICAgICAgICAgIC5udW1fcGFyZW50cyA9IDEsCj4+ICAgICAgICB9LAo+PiAg
IH07Cj4gW1NldmVyaXR5OiBMb3ddCj4gSXMgZ3hsX2dwMF9wcmVkaXYgbmVlZGVkIGhlcmU/ICBJ
dCBpcyBpZGVudGljYWwgdG8gZ3hiYl9ncDBfcHJlZGl2LCBzbwo+IGd4bF9ncDBfcGxsX2RjbyBh
bmQgZ3hsX2h3X2Nsa3NbQ0xLSURfR1AwX1BSRURJVl0gY2FuIHNoYXJlCj4gJmd4YmJfZ3AwX3By
ZWRpdi5odyBkaXJlY3RseSwgbGlrZSBneGJiX2ZpeGVkX3ByZWRpdiBhbmQgZ3hiYl9zeXNfcHJl
ZGl2LgoKClllcywgZ3hiYl9ncDBfcHJlZGl2IGlzIGVub3VnaC4gTGV0IEdYQkIgYW5kIEdYTCBz
aGFyZSBpdC4KCkkgd2lsbCByZW1vdmUgZ3hsX2dwMF9wcmVkaXYgaW4gdjUuCgo+IC0tCj4gU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEw
LW1lc29uX3JlZmFjdG9yX24tdjQtMC1jOWM4MDhiNGE3YWRAYW1sb2dpYy5jb20/cGFydD04Cgot
LQoKSmlhbgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFt
bG9naWMK
