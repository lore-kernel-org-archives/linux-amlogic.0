Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94737606A320
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 03:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wBN8S+7L;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Wlb3p3d6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f6Y0xzuSEFsK4NYiMXqpE3/aslBiiJAFM6a2wiw4o74=; b=wBN8S+7LXF5d3BQbFKXUhO8fpU
	ndkGHVmeYTog1XBdP7JLThl7/uwFDNfMMAXYIX9dqk9+Cn1rKu1Bf4rji5wENiHsgSeeYd43bNFsD
	SY3xBjua3Mvwzn7ygTWXUDSr+wUk6xU8ZvTb2EK0rJPN0sRYBgxCM8w/79YsKf8/lmu9hF2Cly01B
	M/sWsA1+dvkLReSktftfjgSv4Hd5V16ZTtBV3VBrvyKBO1du/8y7lhpNJF0QGs9E+9M91dk3Zkjoi
	e+LtKfvM3onpFzTbvEcqpqfU1nQHlJKKoTrisgY0ZbPy70hbt+LpXLJCMOHauvNGmNobr6YCNlE2S
	LgS8B0BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEDp-00000006P8p-0Run;
	Tue, 01 Dec 2026 03:08:01 +0000
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEDm-00000006P80-0ntX
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 03:07:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uIiHc6c0a4Vlu3lCNMqLKIOidL7YpM6AKVHtHtNN7Mm2fAeFCUDH4rrtXoa6fYEJz3zAbIkoBnWcU0w7dQu1UAz8bWm8WOVgt4AmsNjO0nlY4L2CCIeeNewhj+G+kNrzZDDSlPuroLzD3OKJSTiw4dbP3Opmbp5BdeAGduV3Zi/aYii9zVoGjnuTTRrb0O/ACHBT016QYsJ5rdf088Yv9uMyb+7oeNfDM+Go1zYEIFsq4mlDWF+gjAJ7hRCj8v8BI00ctg7qX7a2jpiqqNHBXaI3KZkD9EIBSNILJf6OP7Kcb3mKlrNoNUPNcmg1IQTUteWHtGk99ycE1z2jjb1vYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=agEemTq4aS+/CZ2iQ97kwka6+haCreyNJVzzYZLuCow=;
 b=XmVqjoH7ElIONhiPW+LUeOyqKQ2I7TtCnefGKimZl04dWxAziUI5rZXYOaGGPMWSBoKK3MERAaHscAiPX2BZhk40uoVBgVIgeLZ7150TT3g1G1fOtOS7FCc37Yq5jhD1246zKms7O4dxusEnBJlX2mZUbQnwVlDMvptEclEaYqcUbZzvYd8l55sr1OkibnKzTjy1b7uZoOBCtOfPvNj7vwAUjqbIs9mLwHHMxsNzbm8yyQtgF0B7w+Yh8nsotLtC/hOL7TvCGzR23rr9ZnOETUIVDFfcKlGoHoz6kz7J9IcRlPO5BMQ9dEJ4TQM9kyHlHTppu+UtpLpQtLB6FLFeOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=agEemTq4aS+/CZ2iQ97kwka6+haCreyNJVzzYZLuCow=;
 b=Wlb3p3d6LW7Sp+EfR9xDPD/Ie/kQsBjyrTKtdcLlCMkm/98d29s7ONZ+y0x7wgUEZj8gRWyb7sPjbnoXvFgT5Au8E3Jqo29fjkuMO+r9eFm4SW5H/cQUG4/T/NqJvi/AV9E6NLvMIseEfyThJ4eJqJub3DXSyVT9/UOX0Hh2nCXIkr6bTKmsZWjwjA9A20EdoX9GuuN/ECJxzTiMz58M0gyLHI+p90gTMrmABjvxzLxMcRgCpgDfotpQq7F+bucbGaMooLw7Nyrua0XG6ZVAL+WemD3JOmGD9APmMuxu5NtADicdKhz7w6skiiPDAOV3KpTmVaRZezdA1BC6Konvnw==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by SEYPR03MB8580.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 03:07:51 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 03:07:51 +0000
Message-ID: <807f4ab3-632c-46a0-8827-ca7c1f9b707d@amlogic.com>
Date: Tue, 1 Dec 2026 11:07:48 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
Content-Language: en-US
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
 <sashiko-outbox-241019@kernel.org> <aw18Za1zi5XLNV4r@monoceros>
 <aw19qgHbRH9oGfYL@monoceros>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw19qgHbRH9oGfYL@monoceros>
X-ClientProxiedBy: SEYPR04CA0014.apcprd04.prod.outlook.com
 (2603:1096:101:2ae::15) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|SEYPR03MB8580:EE_
X-MS-PublicTrafficType: Email
client-request-id: 23475220-5ed8-41ea-aa3b-44bcd782cb84
request-id: 12b07824-b832-46d1-129a-08df4f584936
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|10067099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|22082099003|18002099003|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: OIMnY38NzsWou5E8+9ikwzviYWBlvpUsgXjywMVJj6LdC257nFyXjLZpBHA9yIE7rOyXbzQRySTCsdbrxPReY/DHlOKvIrh4m+Fz3imQwLN/MjYJhK1Qsje9UQ7wEj5i+0aJRjUjoBZOWN6vwIBfHgfxVhF4uYPOYyl9IMSW/JpmW/fRTLY5mbzLiLeZ1+WuCvSGxngUcZQL5I6lSOsTM9aYFGiDQt/J69VymfJP7DB4pP+UXjzkg4rXywKwAdU+97ITZjdV5BMgVHlxWyz5JhQKfb99iDOmt9tD2hgcNP7u6IFDmiUNACtzhbHG3AVScJNbJjr7mOTYhDp81ZYcqYLDVpQKah1I5UEywHA+YqVdKYBj0EZR+Kp6FV7Ts1zwgvPk6Ro/7K613bVcubvpDFaSJF6Fs+2QPLPa0E+QrKLoA+p59uEhyBM2hcSBxzw/YEFIf0aOEfYPZbHDQdh/EcyoM5NpUQfvug5cMxeWvhwBQdkT6GF8rUZwp78cFXcJ1CmFYXOWzciDcldckazfFSARlO0s4oM+jDAsgD4KjsOmNhwRv245xOmg3vtWAXbNbgby5y2/bRBf7lbnJ72mk8i9/T1N+0onir1pK7NnI4gLcvIifzaZQ8BRrjLKZsHlbpPo1NCneJGKX6XjcaHfOjgrnmgAVXqt/ACQJX6XqqU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(22082099003)(18002099003)(4143699003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QmlsMlRvRWx2OHFGN1lBV3dXUHZ4SlE1WnJrZ3pBUnFIR0dKWkRGbWl1aFNE?=
 =?utf-8?B?UXE1LzhLMTRCTzc2azhDemtiZmZGVUR5dzhNUlVmK0cwSi9YU25VWnRDU2RI?=
 =?utf-8?B?bmVMZ1RKaks3V1JoTzFoM0pRRk9LTVZYbFNsRTFEYllXeXd2OEdEMTFrNGdX?=
 =?utf-8?B?dVBGQksrakYrRU5rVXlaNUVSTkNncGN3WVBkSitkNnA0dEV1bW5zUjJ0c3VE?=
 =?utf-8?B?Uml6TURlV1BwbFdFR1RVRVBLRUdyOEs5a0FMK1ZXb3BOcmZ6MXluQ2NDends?=
 =?utf-8?B?NlE2WlVQT3J3UDVMVDlJeWVwUWVnelNOQy91MmRZeEFQR3Y4M003TmhUUEx1?=
 =?utf-8?B?ZHlGWEtRTjUxUkZ0bWJHMHp1c1dEY21aeFR1VktHVnAwVFFibGRkQ0N2MlVw?=
 =?utf-8?B?empHTzlLNDZFNzlFanc2WDF2aUl5SjkyTVBvWXJtWS83UXFwQ2FQM2FFMnJi?=
 =?utf-8?B?aHR6MndvRVFIR0ZaSnVMUnJVT0xJU0lESjR4VXRCK2pPdFhmVG9BY3lQS3Rj?=
 =?utf-8?B?eTlpYWc0VEhnYWo0R2J6RU1QRFUvYlJKYVhFbVlnVGc3RFR4eHB1Tk1aR3lX?=
 =?utf-8?B?UHVpUGMzK2tkL2xsdXVUUDhKbVBJL3ROYWNYbE9qN1hwTTlCdkwxd2F1aG9M?=
 =?utf-8?B?OHgxbE1BV0Q5UzkxcW5NelNIeEFhRzNHVU5mM0szOEdQVEY2N0xZc2JhaWEw?=
 =?utf-8?B?WUF6clRkRFRnanRPemViaTFobXJVcEFLaG9JOGh6M3lRRU1ZVlJrS1VTSnUr?=
 =?utf-8?B?UFhZOTR6bWh0T0UxOXYzSFVuaXo1SGdiRWxSOUhWeUc1bGptVFNGTi93ZzVa?=
 =?utf-8?B?U2xFM1ZhRUpnNGJCRXU2bHBnbWVuRS96RWFnd0NuelJGa2JUa0ZUVWpPZ1pY?=
 =?utf-8?B?N1dhbEo3cjVZNHZRU3k2Y0tlWEg5eksrZGNwS2liT2dIdi9WY3RGbEwvcW4z?=
 =?utf-8?B?YXRJK2VVQjFURUNkSFd4STQySTJtVDZyVlVOVmI0R3VIOE52cEZEc0hEY0tO?=
 =?utf-8?B?dWFET3hISk1uVWpodkZxY2pNL1lhRE1VMDRGdmY3bWpJSG9yK3pmL3lEM21Y?=
 =?utf-8?B?RW9JS0pTcUNrR3NsR0dqK3Y3OW1BQUQ4ckw3WjBaRFdGemZxYXdUakVqTkMz?=
 =?utf-8?B?VXh3SXN5S0V5eVFweGZDYmZjMXlvNlZ6TFZUV0tkdldaT0gvNW92UTg0cmIz?=
 =?utf-8?B?bFluaEdWWXl5WmtMeDVxZmM3N2JTN215SWpNT0IyaTZHanVqNmJ6NE4xeW1K?=
 =?utf-8?B?ek5YREM4dEc1UDY4VEhMWGhtNk9EMzBSZ1lpSDFiTHRFMDBXSWgvMlVhZnBD?=
 =?utf-8?B?TEhjdWxxcmpzTkFDYUt2M0poUnVZZy9TMUxLOVAvWDIzTnZaak1TRW1rMkl3?=
 =?utf-8?B?QWM4VldnUmIrZm1DM09QYk5lUG9aWWhWS3lsNGZkL2U1Q0trdWd1WXl0MDVr?=
 =?utf-8?B?dVdnS3BMZ0ptakZ2TU1Tb3FPUTNuOW1WelczZFFRak5GVldjb005V2JlU0N1?=
 =?utf-8?B?enMzQUJPdUp5ZENVN2VzTWVyd2k5Sm9sdkxUUXpzRTJXQmJTNGoxbjhFOGpr?=
 =?utf-8?B?bGNrbHQ0R1ZkUlIxMUQrNWo1d2VZN0FxaHZMazc5dmN5WlY0RTVtZGIrZEtG?=
 =?utf-8?B?aFVIVXR2dVV1cS8yNEpabFpmMzQvUmFuQlI2a3Vib1pJS2hIeEkwZzNKbDR3?=
 =?utf-8?B?REh5WlovNFhBOUY4UXZrM0VtNjhCcHlLaHFlSEV1MWpCdk8vZFRtUFNKV2ZT?=
 =?utf-8?B?bC9GMVhWbG5oa3VnVUp6TndEeUtaOS96V2k4Uk90WndVSzNZNGRIUDdEWVk5?=
 =?utf-8?B?QitwZnVST3N0cjFwSkc1QjVYSFVXSUFPKzJsQW5HQkJxSlVYQTJZS21kS1ZR?=
 =?utf-8?B?ekp5TlI3a093U2JKQjl3OG5JRWRhbnZjYlFZYlVTUW1FL01CVUd6cENlNTF5?=
 =?utf-8?B?TXFYRkRTc1haQkdNZ1NleHBQdUZIODNHT1RsOHVjb2cvRmg1Uno0amZ3MVo2?=
 =?utf-8?B?ZXA1bytudnNVWExvU2JXbW1nM3cyQ2RKWXRJL3VXaUFIY1V2UFMwUGpvOXpn?=
 =?utf-8?B?UVoyUEMrN2IyWEVmbmhhMjRBMkxzcFRQVkZMNk54bDdvWnRPcE5hZkFQUjNL?=
 =?utf-8?B?K25VMFRDd2M3OFkrdHczUFIrb2dreVB1QmxDbUY5amp0QWtSUFdRY2xnWkpC?=
 =?utf-8?B?WXZiOHRPQ1BJZHVDVU81dUVKRkRIbWNXbWUyUTMvWHd2OW1RM0hUY1dNQTRp?=
 =?utf-8?B?aCs3cUZ0a1ZHQmpXRHNoRFJqSStINUdMTGJ1cjJBY2tvZ00vOGtVWmFNclRl?=
 =?utf-8?B?amJRbytMVENEaVVXNDVRNlRQOW5Oc0FxWjhtbmxRSDNacGEvVEg2WXp0MmNv?=
 =?utf-8?Q?OIc+xaiXDlUQELSo=3D?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12b07824-b832-46d1-129a-08df4f584936
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:07:51.5197
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jyuhgHVjH3UDfM4eLL/nHK2Jfu6JMIVhEAZdny8uQIJSdrPmu27zh4mJl7kPmKt6Ah9Hhsem32AMCTHx4KlSdx88vJLjFxQbYMq+Vitjq+o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB8580
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_190758_232042_D8084A92 
X-CRM114-Status: GOOD (  11.79  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVXdlLAogICAgVGhhbmtzIGZvciB5b3VyIHJldmlldy4KCk9uIDIwMjYvMTEvMzAgMjE6NDUs
IFV3ZSBLbGVpbmUtS8O2bmlnIHdyb3RlOgo+IEhlbGxvLAo+IAo+IE9uIE1vbiwgTm92IDMwLCAy
MDI2IGF0IDAyOjQyOjEwUE0gKzAxMDAsIFV3ZSBLbGVpbmUtS8O2bmlnIHdyb3RlOgo+PiBPbiBN
b24sIE5vdiAzMCwgMjAyNiBhdCAxMjowNjo0NFBNICswMDAwLHNhc2hpa28tYm90QGtlcm5lbC5v
cmcgIHdyb3RlOgo+Pj4+IHB3bTogbWVzb246IGFkZCB0aGUgUFdNIGNvdW50IGRyaXZlciBkYXRh
Cj4+Pj4KPj4+PiBUbyBwcmVwYXJlIGFkZGluZyBzdXBwb3J0IGZvciBYWVogd2hpY2ggZG9lc24n
dCBoYXZlIDIgYnV0IDEKPj4+PiBQV00gb3V0cHV0cywgbWFrZSB0aGUgdmFyaW91cyBsb29wcyBp
dGVyYXRlciB1c2luZyBjaGlwLT5ucHdtCj4+Pj4gaW5zdGVhZCBvZiB0aGUgY29uc3RhbnQgTUVT
T05fTlVNX1BXTVMuCj4+Pj4KPj4+PiBSZXZpZXdlZC1ieTogQWxleGFuZHJlIE1lcmduYXQ8YW1l
cmduYXRAYmF5bGlicmUuY29tPgo+Pj4+IFNpZ25lZC1vZmYtYnk6IFhpYW53ZWkgWmhhbzx4aWFu
d2VpLnpoYW9AYW1sb2dpYy5jb20+Cj4+PiBbU2V2ZXJpdHk6IExvd10KPj4+IFRoZSBjb21taXQg
bWVzc2FnZSBzdGlsbCBjb250YWlucyB0aGUgbGl0ZXJhbCBwbGFjZWhvbGRlciAiWFlaIiBpbnN0
ZWFkIG9mCj4+PiBuYW1pbmcgdGhlIHRhcmdldCBBbWxvZ2ljIFNvQ3MgKFM2LCBTNyBhbmQgUzdE
KSBhbmQgaGFzIGEgdHlwbyBpbgo+Pj4gIml0ZXJhdGVyIi4gIEl0IGFsc28gb21pdHMgdGhhdCB0
aGlzIHBhdGNoIGFkZHMgbnB3bSB0byBzdHJ1Y3QKPj4+IG1lc29uX3B3bV9kYXRhLCBzZXRzIC5u
cHdtID0gMiBmb3IgZXhpc3RpbmcgdmFyaWFudHMsIGFuZCBwYXNzZXMKPj4+IHBkYXRhLT5ucHdt
IHRvIGRldm1fcHdtY2hpcF9hbGxvYygpIGluIG1lc29uX3B3bV9wcm9iZSgpLgo+PiBUaGUgdHlw
byBpcyBtaW5lLCBwbGVhc2Ugc3RpbGwgZml4IGl0IPCfmYIKPiBJIGZvcmdvdCB0byBwb2ludCBv
dXQ6IFBsZWFzZSBkb24ndCBkZXNjcmliZSBldmVyeSBpbXBsZW1lbnRhdGlvbiBkZXRhaWwKPiBv
ZiB0aGUgcGF0Y2ggaW4gdGhlIGNvbW1pdCBsb2cuIFNvIG1lbnRpb25pbmcgdGhhdCBucHdtIGlz
IGEgcGVyCj4gY29tcGF0aWJsZSBzZXR0aW5nIG5vdyBpcyBmaW5lLCBidXQgcGFzc2luZyBwZGF0
YS0+bnB3bSB0bwo+IGRldm1fcHdtY2hpcF9hbGxvYygpIGlzIHRvbyBkZXRhaWxlZC4KPiAKCldp
bGwgZG8uCgo+IEJlc3QgcmVnYXJkcwo+IFV3ZQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1s
b2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
