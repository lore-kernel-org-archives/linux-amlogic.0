Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23147606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 11:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mMH12Ke5;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=OLgyzg35
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yQ2NLZfK+ihc1hrWAOQy1hIkc4pec4cGBokB5PtFlc0=; b=mMH12Ke5vq+B0OVkWFxMwTeEHc
	05EzDBxtgkwulUk7gx+P/C51Fof4WncuiH+oKjN1tUG1sugjPEITh9+IIWug3UDAkpvsobMuGlRW9
	qf3Ws/tCKndmKplu+6IklIHOTO/yStFFyhQgJ+XYV2kOUSUyRqRlgFHDNzTyJU5pObKhBCf5dp41h
	OI3qHZF8zuGhjHLX5nszEI7spR26u+GpyjFjE+1ieNGOIq9Y4LwUS+ytaZhRnDxyYjfBIHDpGgbUx
	AQmG7E5Kmad73uKmvPTwYgZHOoK+ktQRz4o9l+Ymx3S7gjaSnXRblxidUspdc3Udp2kX6rgqHGehG
	uC4aMYsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbmA-00000007rKv-3aoi;
	Mon, 21 Dec 2026 11:41:58 +0000
Received: from mail-japaneastazon11022105.outbound.protection.outlook.com ([52.101.126.105] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbm8-00000007rKO-2ohQ;
	Mon, 21 Dec 2026 11:41:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AL0yMuaVA/Rq8o4Tx+3w6fTIaZzrqLdSeX+n/lXXtZJBPZhHNtHfBHd+IXvftxLd0sEwpQ7JKFMzObHn+fpp3W9VPJMoaBwFRKFpd6QdAArA/xEnTegTwHpxGXhB82mHncgm+SYJHgIe3mHQNkdgsTtFXENPq9IAEIEWObG+Dyt8XkoDmO5FdE3P444gu0AvwTpnamwbph9QWYMCjOkn+cXjNWtC++BNyQpq6Ns/1praIS8cICs7pcggpXkUg4H9HMvmQg4PGu9oi4FA1AmWsHQ+FYCwAaod3L5RYLlvdyyDIXga+EV75w7SPLeK4A7xayAcTWPmXezgOtbiTE7/iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5MaX+CgMuVm2mW9ENpuKWDdbx75xrpxzGoELQFRgbyk=;
 b=Xam0LiK7D9eP4Cmeb/TT4iMDq+d6YFGFyJSuSdxv2zf81Aiv2aMjrDZCs0mxa23s22YSJAgwyHl8o9pzKeo700TmSr2v1WQXa4eHWwMLKd3KGEXshVmCdj9nk6ggDXN5b7rCxvvZDoPUPEoWXpZj1Z/v7I0JF1gFuWCwb1mLZKKdbn+g1wJwoRaQIkVvrwqu02G3RRTUMadXl0T/KQDdJckGDH03cj/U5PaOmsVPfOxg7a0FGN1oLhO+PwA5YvdYh1OIQNILwTUrEVSLfGwhh7pERJ7mhXOw5OkRrzCZNKZnupOzSSlJF9w3Ajts1/E2MtLtyG9rWxFvRFmB5G0iaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5MaX+CgMuVm2mW9ENpuKWDdbx75xrpxzGoELQFRgbyk=;
 b=OLgyzg35QwlsPsA+/+0EdMKs6LPXK9kzh794wkLtnfK0pgQPZldlLFHA9zWfFDjbkBkSnycP+IsPEOaSnE7SnGRymoaby6V3wt+YdxWrPb3T0JW92+fICO5SEYDxiZ7VgPy8tYlYrdpIkKHkHZI4eQ3iX78Ex0D0/KdNzyIu9oidIodWxWfB+ORdC8cnnzF93piI3MTScoQwBWFgM1eyoEUNDHs8Fwa6atH4BRn5LohwBNWMV82vvSydSqSznC5kWaIKuSILR+ephN4eNb0+6ItWQ2gLUln1sGWD/fxG1ykGIa3529V8ZrWE/rOPtr1bR0uK6nBqLBx3lweGO+40zg==
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com (2603:1096:400:426::11)
 by KUYPR03MB9903.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 11:41:48 +0000
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0]) by TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:41:48 +0000
Message-ID: <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
Date: Mon, 21 Dec 2026 19:41:43 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] drm/meson: Add RDMA channel support
To: Neil Armstrong <neil.armstrong@linaro.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
 <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
From: Ao Xu <ao.xu@amlogic.com>
In-Reply-To: <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
X-ClientProxiedBy: SI1PR02CA0049.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::18) To TYZPR03MB7396.apcprd03.prod.outlook.com
 (2603:1096:400:426::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB7396:EE_|KUYPR03MB9903:EE_
X-MS-PublicTrafficType: Email
client-request-id: baf2ddbb-a3e7-4177-b3c0-5288cc89a18b
request-id: d55fbc61-5605-4b87-a6c4-08df5f576580
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024|42112799006|10067099003|6133799003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261022113327099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|921020|56012099006|11063799006|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: k0tDGOWYouiI3QSDCvsELdQFAi3skcetZzjQb7kQRYxey/9MYsU44+Dwq7Bi2yvypeZmmIpYt7PgF/Pn/DWWV9+BeA830G0Ufi3PIoyFOOL01HXIdcfJKZ7E5Rovr4oZOOBKoV/JNHcSJahhoHdqYavFbDx67vH5Fdg9rkmQGxPW9UC9InzMsXPOvanCjFjsdQuu4doTk69nIxK2vRL1Z9J4sbQawyGT/Fb6iVsjqCRfzzSjfBdP//yrfdU1BTzvNtuhAGb95BJe4OZB2OpIJUIEWXYSyxWruuWpgO4dHh4Bl9uLdrRonm5Qv8eLLT2axirfgZ+PiWAJCz9U+TvCLx2nRjm4sH+j6+GKHkeIiiiq7tw4/hL9ORd4b0omLkJCQGzkpawsCR0Byvj50CkUWCvqU8dijoGWLM2csg0aNT7PVH5z1Oazr1CUBkOKHBQJf6Co1IJzCE1/wHZCYWLdbm8lt0iqe35NLHONH78Xe4ByDmJTSrOtdpSD4DfTFH1aW2TwC5DBGTWB7euVbOtk4yCuFkbaBCAQmHlo8NCvs3wKqznyEqisbcZc8dEbXOLLOZSAI8RObwju11kvCqWWmwqXzwWrKpOjBuZE06w0j7Qaxlxx/sKzU6EC4/27kKoSQHVzQhiUqMUxEvLHuu2TB7hnq6Wc75g7psokqr0RsNpcG4Z1UlYZT6/Neewb4M7iUpraJ84jrhaQOEFBz0ES4w==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(42112799006)(10067099003)(6133799003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(921020)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VFJpTE11bHUyQTRWL0VJdmRyVlM5T1k3TVBCSWwvOU1RR1B2ZG4zTHlFR3Jn?=
 =?utf-8?B?OUdQaDZHOE1EZWRZZlM4SjkvNHF2cElSMjFNYmdKb0ZlNWtXdjU0TFB1OXkx?=
 =?utf-8?B?TTY5WkJtbzVpc29yZWZnYkRkRnFwUC9ET00zTTVMTmFpTldmZVZOZWYyV0Z0?=
 =?utf-8?B?dW1lWC82QWJsdER1RzJ1SnowWHNXem03aVZaSlQvSEtFTUN0cTZ0Q3dDbEVJ?=
 =?utf-8?B?MDNNTk04WTBUNEI4dUFnV1NsaDNyczRCWkN3QW1XNzJEdFZCZm5HZTN1b0dO?=
 =?utf-8?B?SElkWnpSUHY5bWNHcEpuL3dWZTFzVzA3VTZSRzBhSEZZK25QdHRXTEQxOHVT?=
 =?utf-8?B?MTF6ay9VQkVicmUzZzR0akpnWlU4YlN6aXRQTXZjZjQybElFOWdua1M3VzJG?=
 =?utf-8?B?YkQ0dngrODc1QTlOREZZZnRONisyL1hzc3Q0UEk4RnYvRFJFY0xNZzBYNXJ3?=
 =?utf-8?B?VUtuMHBpaWE4WFEyQVRMLzFoNENyeHJsaGRka1FjYitwMGVuY3lhczV6VFE3?=
 =?utf-8?B?dWVQVUdMV2JvbEczd1NHbjNVa1JEd21XWGRhRXAwMU04d2NvRUVFL1BJVmdP?=
 =?utf-8?B?V1B1c2ZGY1F0a0NWTE9GelcwR1FidEJxUExYeUowbGFIR1h6VmV6V0x1U3lh?=
 =?utf-8?B?dXArQVcxWkFUV0hDditYL1hXNTY4QVNMVDNXT09WSElSMVNIQ2lrQVNxUzY3?=
 =?utf-8?B?VXBseklGQTBQRHpXbkFZVWRFVzJ2S09ndTduWUdBZ2ZxckVIdmlPSEVuM0xp?=
 =?utf-8?B?aUZYQTA4eEVvU01kQ1VRbDVDeGRWZ2xPTUJ1enRMM2VFdnVWT0IzSlF4cmcy?=
 =?utf-8?B?OEtrQi9QelkzWlhHcDZqMWNnUWovVHdZaEZhMUNnSnVldnFKTGdOS21ZSTZC?=
 =?utf-8?B?OGZwNDN5R2ZMV1U3emMvaWhkeTl0eHVmNDNzYWRwTnh4eExpWWFiTXhVbUJw?=
 =?utf-8?B?ZUpCMmhvVGYyWFZENkdBbm5BTEZ1MFpqSU8rdnEwK3M2endsVER3d1E4NytS?=
 =?utf-8?B?Y1pWOVA5ek51VGF5OXFVclRRMTdxb05iVkRCeHg2aW0rVVFKdWxsNlZUMmFO?=
 =?utf-8?B?U2FzcXhMaXNWOThwbEZ5dm1UZlVXcVUra00vNUtsL0MrbDh3U0ZlTlVCQnhz?=
 =?utf-8?B?dzN2T2s2bVNLaVpKMkp6cnpmTlVzL2piVElDWU4zM1FHTVBjWm5IdUNpK0Y4?=
 =?utf-8?B?d2tvYXZuWWQ1Y2Z0QzBzclF0eVQ4UUU3NGlOTU1qUU9UeUR3SFlLbmVybHo2?=
 =?utf-8?B?dytCZEVDRUlnRDAwUlZHNjh5b0hlUHVlVE9iRnVOTWhwemdoOFZyMVRFWjdU?=
 =?utf-8?B?RTlkRmV2Qm10ekRUem9Ub3RTWi9UMEtKQUVZL0J4WVJlVCsyZHZkYWRPYmk1?=
 =?utf-8?B?UG5aRVlsbmNTT2lXbHZvdlNaNFRkRGwxUEtjdjN1b214V2xnTFRta1QyZDNp?=
 =?utf-8?B?SXlPRElMMzR2UnA3dGJIQUpoTnVMUUx0U0VmN2MyUitIQ0xUblRSMm8vVnlw?=
 =?utf-8?B?SHVaR09oQ01aWVk2TzY2elBXQUY2WCs0dGp2amhwUEc0TmNIYXV2dXAweUlJ?=
 =?utf-8?B?Rko5SS9Objl2cDhyQzIxYmRnVVI4dWV4SHBYek9CaWpjbll6cDRCeFJpS1dm?=
 =?utf-8?B?WWsxMnJGclVHWEd4Ui93dFk4SmlIejR1QkV2NkxtQkFYT2oyaE55Ky8rYkx5?=
 =?utf-8?B?MDVJbEpxOGZpb0ZWMlNzeUY0UGpVRUQxTnkyY2t5akoyZndNUm9rOHZPZ2hz?=
 =?utf-8?B?RCs3MmxYNWxMaFBIRTJaYmt6QmtFQ0xYWVZtVmkxUURsYlJjdGd4TVlmWVht?=
 =?utf-8?B?WXZpaGtMR0p0SEdoNGJEYjNaeE5YSG5qdjRPd2JwUlNnTStiR0N6cVc5U014?=
 =?utf-8?B?czk4TU9tcjlHd01xWm16ekdVK3ZrSzQvS1o1dldMWEw4WGNpZC9FS2JrZCtT?=
 =?utf-8?B?WklnSWxsTGVsQ0NoN21NSDdCSUtvZGxleXVEamhlclMxcU1hYkdaelJxTzAx?=
 =?utf-8?B?NWw4SURQLzBweDk2SWVudXk3ektzaDVVTXQrSHIwWGxlRUdyWFN5cjRvclgr?=
 =?utf-8?B?bEpHN201cDRzaUNDZGI2U1pramtuOEQveWNQbkxmZS9mSUNGcnQxajYrWmZ2?=
 =?utf-8?B?YkpneW16bHE3clVXL1V0TGlGYmFyZmRqcEZMSnZZenFLTWFXbXdMcDdzV2gx?=
 =?utf-8?B?TGlOZUVFRmxWaWJwaWZaREtiU3ErclFsY2ZCaExVRHNDbFpRSXRqMENKTDFT?=
 =?utf-8?B?VlU5VXMrbUhSRGpTQTNqM0wzVjVpU1daNUJKZXFBalcyRlptSlJLejBSd2c5?=
 =?utf-8?B?dFpqMmY1cUdoWXA2YUR1S3dnVytMeFE1L09tNXIvMDZ4Ty9YcGpUQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d55fbc61-5605-4b87-a6c4-08df5f576580
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB7396.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:41:48.1523
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bHami3/dTInAWHcy+FQgUcT1czjkjGhz5JJK0dND6Ppoluw/GcRiu9IAmhd6RduVRetV8J8fjerLb5uMkRvGzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB9903
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_034156_745198_A113325A 
X-CRM114-Status: GOOD (  19.24  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTmVpbCwKClRoYW5rcyBmb3IgeW91ciByZXZpZXcuCgpUaGUgbW90aXZhdGlvbiBmb3IgdGhp
cyBSRE1BIHJlZmFjdG9yaW5nIGlzIG5vdCBsaW1pdGVkIHRvIE1hbGkgQUZCQy4KCk9uIG5ld2Vy
IEFtbG9naWMgU29Dcywgc29tZSBSRE1BIGNvbnRyb2wgcmVnaXN0ZXIgYml0cyBoYXZlIGNoYW5n
ZWQuIApBbHNvLCBkaWZmZXJlbnQgVlBVIG1vZHVsZXMgbWF5IG5lZWQgdG8gdXNlIGRpZmZlcmVu
dCBSRE1BIGNoYW5uZWxzLCBzbyAKSSBpbnRyb2R1Y2VkIFJETUEgY2hhbm5lbCBtYW5hZ2VtZW50
IHRvIGFjY29tbW9kYXRlIHRoZXNlIGhhcmR3YXJlIApkaWZmZXJlbmNlcy4KCkluIGFkZGl0aW9u
IHRvIE1hbGkgQUZCQywgb3RoZXIgYmxvY2tzIGluIHRoZSBPU0QgYW5kIHZpZGVvIHBpcGVsaW5l
cyAKd2lsbCBhbHNvIHVzZSB0aGUgbmV3IFJETUEgaW50ZXJmYWNlIGZvciByZWdpc3RlciB3cml0
ZXMuCgpMb29raW5nIGFoZWFkLCBWRElOIG1heSBiZSBpbXBsZW1lbnRlZCB1c2luZyB0aGUgVjRM
MiBmcmFtZXdvcmsgYW5kIHdpbGwgCmxpa2VseSBuZWVkIFJETUEgc3VwcG9ydCBhcyB3ZWxsLgoK
R2l2ZW4gdGhhdCBSRE1BIG1heSBiZSBzaGFyZWQgYnkgYm90aCBEUk0gYW5kIFY0TDIgZHJpdmVy
cywgSSdtIAp3b25kZXJpbmcgd2hldGhlciBpdCB3b3VsZCBtYWtlIHNlbnNlIHRvIG1vdmUgdGhl
IFJETUEgaW1wbGVtZW50YXRpb24gCm91dHNpZGUgdGhlIERSTSBkaXJlY3RvcnksIHNpbWlsYXIg
dG8gdGhlIGV4aXN0aW5nIE1lc29uIENhbnZhcyBkcml2ZXIuCgpJJ2QgYXBwcmVjaWF0ZSB5b3Vy
IHRob3VnaHRzIG9uIHRoaXMgYXBwcm9hY2guCgoK5ZyoIDIwMjYvMTIvMTggMjI6MTAsIE5laWwg
QXJtc3Ryb25nIOWGmemBkzoKPiBbIEVYVEVSTkFMIEVNQUlMIF0KPgo+IEhpLAo+Cj4gT24gMTIv
MTgvMjYgMTM6NDEsIEFvIFh1IHdyb3RlOgo+PiBTb3JyeSwgcGxlYXNlIGlnbm9yZSB0aGlzIHBh
dGNoIHNlcmllcy4gVGhlIHN1YnNlcXVlbnQgUkRNQSBhbmQgVlBVIAo+PiBwaXBlbGluZSByZWZh
Y3RvcmluZyB3aWxsIGJlIGNvbWJpbmVkIGludG8gYSBzaW5nbGUgcGF0Y2ggc2VyaWVzLgo+Cj4g
SSBkaWQgYSBxdWljayByZXZpZXcsIGFuZCB3aHkgdGhlIGN1cnJlbnQgUkRNQSBjb2RlIGlzIGNv
bXBsZXRlbHkgCj4gaWdub3JlZC4KPgo+IFBsZWFzZSB0YWtlIGluIGFjY291bnQgdGhlIGN1cnJl
bnQgUkRBTSBjb2RlIHVzaW5nIGNoYW5uZWwxIHRvIHdyaXRlIAo+IHRoZSBPU0QKPiBhZmJjIG9u
IG9uIEcxMnMgd2l0aCB0aGUgTWFsaSBBRkJDIElQIGJsb2NrLgo+Cj4gU28gaWYgeW91IGludHJv
ZHVjZSBhbiBleHRlbmRlZCBSRE1BIHN1cHBvcnQsIHdoaWNoIGlzIGdyZWF0LCBhbHNvIAo+IG1v
dmUgdGhlCj4gY3VycmVudCB1c2UgdG8gdXNlIHRoZSBuZXcgUkRNQSBpbXBsZW1lbnRhdGlvbi4K
Pgo+IE5laWwKPgo+Pgo+PiDlnKggMjAyNi8xMi8xOCAxNjowOSwgQW8gWHUgdmlhIEI0IFJlbGF5
IOWGmemBkzoKPj4+IFsgRVhURVJOQUwgRU1BSUwgXQo+Pj4KPj4+IEhpIGFsbCwKPj4+Cj4+PiBU
aGlzIHNlcmllcyBhZGRzIFJETUEgKFJlZ2lzdGVyIERNQSkgY2hhbm5lbCBtYW5hZ2VtZW50IHN1
cHBvcnQgZm9yIHRoZQo+Pj4gQW1sb2dpYyBNZXNvbiBWUFUgZHJpdmVyLCBhbG9uZyB3aXRoIHRo
ZSBuZWNlc3NhcnkgZGV2aWNlIHRyZWUgYmluZGluZ3MKPj4+IGFuZCBEVFMgdXBkYXRlcy4KPj4+
Cj4+PiBUaGUgQW1sb2dpYyBWUFUgZW1iZWRzIGEgUmVnaXN0ZXIgRE1BIGVuZ2luZSB0aGF0IGNh
biByZXBsYXkgcmVnaXN0ZXIKPj4+IHdyaXRlcyBvbiBWU1lOQyBldmVudHMuIE9uIEdYIGFuZCBH
MTIgU29DcywgdGhlIFJETUEgY29tcGxldGlvbiAKPj4+IGludGVycnVwdAo+Pj4gaXMgYSBzZXBh
cmF0ZSBHSUMgU1BJIChTUEkgODkpIGluIGFkZGl0aW9uIHRvIHRoZSBleGlzdGluZyBWRU5DIFZT
WU5DCj4+PiBpbnRlcnJ1cHQgKFNQSSAzKS4gVGhlIGN1cnJlbnQgYmluZGluZyByZXN0cmljdHMg
dGhlIFZQVSBub2RlIHRvIGEgCj4+PiBzaW5nbGUKPj4+IGludGVycnVwdCwgYW5kIHRoZSBkcml2
ZXIgaGFzIG5vIGluZnJhc3RydWN0dXJlIHRvIG1hbmFnZSBSRE1BIAo+Pj4gY2hhbm5lbHMuCj4+
Pgo+Pj4gU2lnbmVkLW9mZi1ieTogQW8gWHUgPGFvLnh1QGFtbG9naWMuY29tPgo+Pj4gLS0tCj4+
PiBBbyBYdSAoNSk6Cj4+PiDCoMKgwqDCoMKgwqAgZHQtYmluZGluZ3M6IGRpc3BsYXk6IG1lc29u
LXZwdTogYWxsb3cgUkRNQSBpbnRlcnJ1cHQKPj4+IMKgwqDCoMKgwqDCoCBkcm0vbWVzb246IEFk
ZCBSRE1BIGNoYW5uZWwgbWFuYWdlbWVudAo+Pj4gwqDCoMKgwqDCoMKgIGRybS9tZXNvbjogQWRk
IFJETUEgcmVnaXN0ZXIgYnVmZmVyIG1hbmFnZW1lbnQKPj4+IMKgwqDCoMKgwqDCoCBkcm0vbWVz
b246IEFkZCBSRE1BIGNoYW5uZWwgaGFyZHdhcmUgY29uZmlndXJhdGlvbgo+Pj4gwqDCoMKgwqDC
oMKgIGFybTY0OiBkdHM6IGFtbG9naWM6IGFkZCBSRE1BIGludGVycnVwdCB0byBWUFUgbm9kZXMK
Pj4+Cj4+PiDCoCAuLi4vYmluZGluZ3MvZGlzcGxheS9hbWxvZ2ljLG1lc29uLXZwdS55YW1swqDC
oMKgwqDCoMKgwqAgfMKgIDExICstCj4+PiDCoCBhcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMv
bWVzb24tZzEyLWNvbW1vbi5kdHNpwqAgfMKgwqAgNCArLQo+Pj4gwqAgYXJjaC9hcm02NC9ib290
L2R0cy9hbWxvZ2ljL21lc29uLWd4LmR0c2nCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqAgNCArLQo+
Pj4gwqAgZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX2Rydi5owqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoCB8wqDCoCAyICsKPj4+IMKgIGRyaXZlcnMvZ3B1L2RybS9tZXNvbi9t
ZXNvbl9yZG1hLmPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8IDYwMSAKPj4+ICsr
KysrKysrKysrKysrKysrKysrKwo+Pj4gwqAgZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX3Jk
bWEuaMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzCoCAzNCArLQo+Pj4gwqAgNiBm
aWxlcyBjaGFuZ2VkLCA2NTIgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPj4+IC0tLQo+
Pj4gYmFzZS1jb21taXQ6IDRlYzZiYzgwY2NlMTUzNGZlMDJhZDEwZjAzMWE0Nzk1MmI3YWZmYTcK
Pj4+IGNoYW5nZS1pZDogMjAyNjEyMTgtbWVzb24tcmRtYS1mMTIxMzFjZTM1YjEKPj4+Cj4+PiBC
ZXN0IHJlZ2FyZHMsCj4+PiAtLSAKPj4+IEFvIFh1IDxhby54dUBhbWxvZ2ljLmNvbT4KPj4+Cj4+
Pgo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2lj
Cg==
